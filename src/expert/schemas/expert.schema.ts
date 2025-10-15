import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document } from 'mongoose';

export type ExpertDocument = Expert & Document;

@Schema()
export class Expert {
  @Prop({ required: true, unique: true })
  E_id: number;

  @Prop({ required: true })
  nom: string;

  @Prop()
  photo: string;

  @Prop()
  description: string;

  @Prop()
  bio: string;

  @Prop()
  mastery: string;

  @Prop()
  backgroundColor: string;

  @Prop()
  rtc: string;
}

export const ExpertSchema = SchemaFactory.createForClass(Expert);
ExpertSchema.index({ E_id: 1 }, { unique: true }); 