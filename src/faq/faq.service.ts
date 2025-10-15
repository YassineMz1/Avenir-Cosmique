import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { FAQ, FAQDocument } from './schemas/faq.schema';

@Injectable()
export class FAQService {
  constructor(
    @InjectModel(FAQ.name) private faqModel: Model<FAQDocument>,
  ) {}

  async create(faq: FAQ): Promise<FAQ> {
    const createdFAQ = new this.faqModel(faq);
    return createdFAQ.save();
  }

  async findAll(): Promise<FAQ[]> {
    return this.faqModel.find().exec();
  }

  async findOne(id: string): Promise<FAQ> {
    return this.faqModel.findById(id).exec();
  }

  async update(id: string, faq: FAQ): Promise<FAQ> {
    return this.faqModel.findByIdAndUpdate(id, faq, { new: true }).exec();
  }

  async remove(id: string): Promise<any> {
    return this.faqModel.findByIdAndDelete(id).exec();
  }
} 