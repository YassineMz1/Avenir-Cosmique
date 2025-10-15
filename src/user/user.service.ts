import { BadRequestException, ConflictException, Injectable, NotFoundException, Post } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { User, UserDocument } from './schemas/user.schema';
import { Tracking, TrackingDocument } from './schemas/tracking.schema';
import { Profile, ProfileDocument } from './schemas/profile.schema';
import { CreateUserDto, UpdateUserDto } from './create_user_dto/create_user.dto';
import * as bcrypt from 'bcryptjs';

@Injectable()
export class UserService {
    constructor(
        @InjectModel(User.name) private userModel: Model<UserDocument>,
        @InjectModel(Tracking.name) private trackingModel: Model<TrackingDocument>,
        @InjectModel(Profile.name) private profileModel: Model<ProfileDocument>
    ) { }

    async createUser(createUserDto: CreateUserDto): Promise<{ user: User; profile: Profile; tracking: Tracking }> {
        const existingUser = await this.userModel.findOne({ email: createUserDto.email });
        if (existingUser) {
            throw new ConflictException('Email already exists');
        }

        const lastProfile = await this.profileModel.findOne().sort({ U_id: -1 }).exec();
        const nextid = lastProfile ? lastProfile.U_id + 1 : 1;

        const hashedPassword = await bcrypt.hash(createUserDto.motDePasse, 10);

        const newUser = new this.userModel({
            email: createUserDto.email,
            motDePasse: hashedPassword,
        });
        const savedUser = await newUser.save();

        const newProfile = new this.profileModel({
            userId: savedUser._id,
            U_id: nextid,
            prenom: createUserDto.prenom,
            nom: createUserDto.nom || '',
            tel: createUserDto.tel || '',
            email: createUserDto.email,
            genre: createUserDto.genre,
            dateNaissance: createUserDto.dateNaissance,
            chiffreAffaires: createUserDto.chiffreAffaires || 0,
            nombreAchats: createUserDto.nombreAchats || 0,
            role: createUserDto.role || 'CLIENT',
        });
        const savedProfile = await newProfile.save();

        const newTracking = new this.trackingModel({
            userId: savedUser._id,
            source: createUserDto.source || '',
            partenaire: createUserDto.partenaire || '',
        });
        const savedTracking = await newTracking.save();

        return {
            user: savedUser,
            profile: savedProfile,
            tracking: savedTracking
        };
    }

    async updateProfileByProfileId(profileId: string, updateUserDto: UpdateUserDto): Promise<any> {
        const profile = await this.profileModel.findById(profileId).exec();
        if (!profile) {
            throw new NotFoundException('Profile not found');
        }

        const user = await this.userModel.findById(profile.userId).exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }

        return this.updateUser(user._id.toString(), updateUserDto);
    }
    async updateProfileByUserId(userId: string, updateUserDto: UpdateUserDto): Promise<any> {
        const user = await this.userModel.findById(userId).exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }

        const profile = await this.profileModel.findOne({ userId: user._id }).exec();
        if (!profile) {
            throw new NotFoundException('Profile not found');
        }

        // Update user fields
        await this.userModel.findByIdAndUpdate(userId, updateUserDto);

        // Update profile fields if present in DTO
        const profileFields = {};
        if (updateUserDto.prenom !== undefined) profileFields['prenom'] = updateUserDto.prenom;
        if (updateUserDto.nom !== undefined) profileFields['nom'] = updateUserDto.nom;
        if (updateUserDto.tel !== undefined) profileFields['tel'] = updateUserDto.tel;
        if (updateUserDto.genre !== undefined) profileFields['genre'] = updateUserDto.genre;
        if (updateUserDto.dateNaissance !== undefined) profileFields['dateNaissance'] = updateUserDto.dateNaissance;

        if (Object.keys(profileFields).length > 0) {
            await this.profileModel.findByIdAndUpdate(profile._id, profileFields);
        }

        return { message: 'Profile updated successfully' };
    }

    async deleteUserByProfileId(profileId: string): Promise<void> {
        const profile = await this.profileModel.findById(profileId).exec();
        if (!profile) {
            throw new NotFoundException('Profile not found');
        }

        await this.deleteUser(profile.userId.toString());
    }

    async findProfileById(profileId: string): Promise<any> {
        const profile = await this.profileModel.findById(profileId).exec();
        if (!profile) return null;

        const user = await this.userModel.findById(profile.userId).exec();
        const tracking = await this.trackingModel.findOne({ userId: profile.userId }).exec();

        return {
            user,
            profile,
            tracking
        };
    }

    async findAllProfiles(): Promise<any[]> {
        const profiles = await this.profileModel.find().exec();
        const profilesWithUserData = [];

        for (const profile of profiles) {
            const user = await this.userModel.findById(profile.userId).exec();
            const tracking = await this.trackingModel.findOne({ userId: profile.userId }).exec();

            profilesWithUserData.push({
                user,
                profile,
                tracking
            });
        }

        return profilesWithUserData;
    }

    private async updateUser(userId: string, updateUserDto: UpdateUserDto): Promise<any> {
        const user = await this.userModel.findById(userId).exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }

        const updates: any = {};

        // Update user fields
        if (updateUserDto.email) {
            updates.email = updateUserDto.email;
        }
        if (updateUserDto.motDePasse) {
            updates.motDePasse = await bcrypt.hash(updateUserDto.motDePasse, 10);
        }

        const updatedUser = await this.userModel.findByIdAndUpdate(userId, updates, { new: true }).exec();

        // Update profile fields
        const profileUpdates: any = {};
        if (updateUserDto.prenom) profileUpdates.prenom = updateUserDto.prenom;
        if (updateUserDto.nom !== undefined) profileUpdates.nom = updateUserDto.nom;
        if (updateUserDto.tel !== undefined) profileUpdates.tel = updateUserDto.tel;
        if (updateUserDto.email) profileUpdates.email = updateUserDto.email;
        if (updateUserDto.genre) profileUpdates.genre = updateUserDto.genre;
        if (updateUserDto.dateNaissance) profileUpdates.dateNaissance = updateUserDto.dateNaissance;
        if (updateUserDto.chiffreAffaires !== undefined) profileUpdates.chiffreAffaires = updateUserDto.chiffreAffaires;
        if (updateUserDto.nombreAchats !== undefined) profileUpdates.nombreAchats = updateUserDto.nombreAchats;
        if (updateUserDto.role) profileUpdates.role = updateUserDto.role;

        const updatedProfile = await this.profileModel.findOneAndUpdate(
            { userId: user._id },
            profileUpdates,
            { new: true }
        ).exec();

        // Update tracking fields
        const trackingUpdates: any = {};
        if (updateUserDto.source !== undefined) trackingUpdates.source = updateUserDto.source;
        if (updateUserDto.partenaire !== undefined) trackingUpdates.partenaire = updateUserDto.partenaire;

        const updatedTracking = await this.trackingModel.findOneAndUpdate(
            { userId: user._id },
            trackingUpdates,
            { new: true }
        ).exec();

        return {
            user: updatedUser,
            profile: updatedProfile,
            tracking: updatedTracking
        };
    }

    private async deleteUser(userId: string): Promise<void> {
        const user = await this.userModel.findById(userId).exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }

        // Delete related records
        await this.profileModel.deleteOne({ userId: user._id }).exec();
        await this.trackingModel.deleteOne({ userId: user._id }).exec();

        // Delete user
        await this.userModel.findByIdAndDelete(userId).exec();
    }

    async findProfileByUserId(userId: string): Promise<any> {
        const user = await this.userModel.findById(userId).exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }
        const profile = await this.profileModel.findOne({ userId: user._id }).exec();
        if (!profile) {
            throw new NotFoundException('Profile not found');
        }
        const tracking = await this.trackingModel.findOne({ userId: user._id }).exec();
        return {
            user,
            profile,
            tracking
        };
    }
    async findTrackingByProfileId(profileId: string): Promise<Tracking> {
        const profile = await this.profileModel.findById(profileId).exec();
        if (!profile) {
            throw new NotFoundException('Profile not found');
        }
        const tracking = await this.trackingModel.findOne({ userId: profile.userId }).exec();
        if (!tracking) {
            throw new NotFoundException('Tracking not found');
        }
        return tracking;
    }
}