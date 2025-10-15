// create-user.dto.ts
import { IsEmail, IsEnum, IsOptional, IsString, IsNumber } from 'class-validator';

export class CreateUserDto {
    U_id: number;
    @IsString()
    prenom: string;

    @IsOptional()
    @IsString()
    nom?: string;

    @IsOptional()
    @IsString()
    tel?: string;

    @IsEnum(['Homme', 'Femme'])
    genre: 'Homme' | 'Femme';

    @IsOptional()
    dateNaissance?: Date;

    @IsEmail()
    email: string;

    @IsString()
    motDePasse: string;

    @IsOptional()
    partenaire?: string;

    @IsOptional()
    source?: string;

    @IsOptional()
    @IsNumber()
    chiffreAffaires?: number;

    @IsOptional()
    @IsNumber()
    nombreAchats?: number;

    @IsOptional()
    @IsString()
    role?: string;
}

export class UpdateUserDto {
    U_id?: number;

    @IsString()
    @IsOptional()
    prenom?: string;

    @IsOptional()
    @IsString()
    nom?: string;

    @IsOptional()
    @IsString()
    tel?: string;

    @IsEnum(['Homme', 'Femme'])
    @IsOptional()
    genre?: 'Homme' | 'Femme';

    @IsOptional()
    dateNaissance?: Date;

    @IsEmail()
    @IsOptional()
    email?: string;

    @IsString()
    @IsOptional()
    motDePasse?: string;

    @IsOptional()
    partenaire?: string;

    @IsOptional()
    source?: string;

    @IsOptional()
    @IsNumber()
    chiffreAffaires?: number;

    @IsOptional()
    @IsNumber()
    nombreAchats?: number;

    @IsOptional()
    @IsString()
    role?: string;
}