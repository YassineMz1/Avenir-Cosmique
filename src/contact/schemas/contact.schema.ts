import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document } from 'mongoose';

export type ContactDocument = Contact & Document;

@Schema()
export class Contact {
  @Prop({ required: true, unique: true })
  C_id: number;

  @Prop({ required: true })
  nom: string;

  @Prop({ required: true })
  email: string;

  @Prop({ required: true })
  message: string;

  @Prop()
  telephone: string;

  @Prop()
  reponse?: string;

  @Prop()
  createdAt?: Date;

}

export const ContactSchema = SchemaFactory.createForClass(Contact);
ContactSchema.index({ C_id: 1 }, { unique: true }); 