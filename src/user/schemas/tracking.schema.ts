import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type TrackingDocument = Tracking & Document;

@Schema()
export class Tracking {
  @Prop({ type: Types.ObjectId, ref: 'User', required: true })
  userId: Types.ObjectId;

  @Prop({ default: '' })
  source: string;

  @Prop({ default: '' })
  partenaire: string;

  @Prop({ default: Date.now })
  dateCreation: Date;
}

export const TrackingSchema = SchemaFactory.createForClass(Tracking);
TrackingSchema.index({ userId: 1 }, { unique: true }); 