import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type ProfileDocument = Profile & Document;

@Schema()
export class Profile {
  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  userId: Types.ObjectId;

  @Prop({ required: true, unique: true })
  U_id: number;

  @Prop({ required: true })
  prenom: string;

  @Prop()
  nom?: string;

  @Prop()
  tel?: string;

  @Prop({ required: true, unique: true })
  email: string;

  @Prop({ enum: ['Homme', 'Femme'], required: true })
  genre: 'Homme' | 'Femme';

  @Prop()
  dateNaissance: Date;

  @Prop({ default: 0 })
  chiffreAffaires: number;

  @Prop({ default: 0 })
  nombreAchats: number;

  @Prop({ default: 'CLIENT' })
  role: string;

  @Prop()
  resetPasswordToken?: string;

  @Prop()
  resetPasswordExpires?: Date;

  @Prop({ default: Date.now })
  dateCreation: Date;
}

export const ProfileSchema = SchemaFactory.createForClass(Profile);
ProfileSchema.index({ userId: 1 }, { unique: true });
ProfileSchema.index({ U_id: 1 }, { unique: true });
ProfileSchema.index({ email: 1 }, { unique: true }); 