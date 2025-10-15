import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document } from 'mongoose';

export type CategoryDocument = Category & Document;

@Schema()
export class Category {
  @Prop({ required: true, unique: true })
  C_id: number;

  @Prop({ required: true })
  nom: string;

  @Prop()
  photo: string;

  @Prop({ required: true })
  titreArticle: string;

  @Prop({ required: true })
  texteArticle: string;

  @Prop()
  commentCaMarche: string;
}

export const CategorySchema = SchemaFactory.createForClass(Category);
CategorySchema.index({ C_id: 1 }, { unique: true }); 