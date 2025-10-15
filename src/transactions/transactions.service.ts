import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Transaction, TransactionDocument } from './schemas/transaction.schema';
import { PaypalService } from './paypal.service';

@Injectable()
export class TransactionsService {
  constructor(
    @InjectModel(Transaction.name) private transactionModel: Model<TransactionDocument>,
    private paypalService: PaypalService
  ) { }

  async createPendingTransaction(data: Partial<Transaction>) {
    const transaction = new this.transactionModel({ ...data, status: 'PENDING' });
    return transaction.save();
  }

  async confirmTransaction(paypalOrderId: string) {
    const transaction = await this.transactionModel.findOne({ id_platform: paypalOrderId, status: 'PENDING' });
    if (!transaction) {
      throw new NotFoundException('Pending transaction not found for this PayPal order ID');
    }
    transaction.status = 'COMPLETED';
    transaction.delivered = 1;
    await transaction.save();
    return transaction;
  }
}
