import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

export type ProduitDocument = Produit & Document;

@Schema()
export class Produit {
  @Prop({ required: true, unique: true })
  P_id: number;

  @Prop({ required: true, description: 'Prix en centimes' })
  prix: number;

  @Prop()
  token: number;

  @Prop({ required: true, enum: ['Solde', 'Token', 'Hybrid'] })
  modaliteAchat: 'Solde' | 'Token' | 'Hybrid';

  @Prop({ type: [{ type: Types.ObjectId, ref: 'Category' }] })
  category: Types.ObjectId[];

  @Prop()
  type: string;

  @Prop({ type: [{ type: Types.ObjectId, ref: 'Expert' }] })
  voyant: Types.ObjectId[];

  @Prop({ default: 'NON', enum: ['OUI', 'NON'] })
  promo: 'OUI' | 'NON';

  @Prop()
  prixPromo: number;

  @Prop()
  photo: string;
}

export const ProduitSchema = SchemaFactory.createForClass(Produit);
ProduitSchema.index({ P_id: 1 }, { unique: true }); 