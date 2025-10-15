import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Schema as MongooseSchema } from 'mongoose';
import { User } from '../../user/schemas/user.schema';
import { Produit } from '../../produit/schemas/produit.schema';

export type TransactionDocument = Transaction & Document;

@Schema({ timestamps: { createdAt: 'created_at' } })
export class Transaction {
    @Prop({
        type: Number,
        unique: true,
        auto: true,
        index: true,
    })
    T_id: number;

    @Prop({
        type: Number,
        required: true,
    })
    user_id: number;

    @Prop({
        type: Number,
        required: true,
    })
    product_id: number;

    @Prop()
    id_platform: string;

    @Prop({ required: true })
    amount: number;

    @Prop()
    platform: string;

    @Prop()
    name: string;

    @Prop()
    gender: string;

    @Prop()
    dob: Date;

    @Prop({ type: Number, enum: [0, 1], default: 0 })
    delivered: number;

    @Prop()
    critiria: string;

    @Prop({ type: Number, enum: [0, 1], default: 0 })
    email: number;

    @Prop()
    sent_at: Date;

    @Prop({ default: 'PENDING' })
    status: string;

    @Prop()
    tob: string;

    @Prop()
    cob: string;

    @Prop()
    lovername: string;

    @Prop()
    loverdob: Date;

    @Prop()
    lovergender: string;
}

export const TransactionSchema = SchemaFactory.createForClass(Transaction);
TransactionSchema.index({ T_id: 1 }, { unique: true });