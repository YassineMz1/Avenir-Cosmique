import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Expert, ExpertDocument } from './schemas/expert.schema';

@Injectable()
export class ExpertService {
  constructor(
    @InjectModel(Expert.name) private expertModel: Model<ExpertDocument>,
  ) {}

  async create(expert: Expert): Promise<Expert> {
    // Get next E_id
    const lastExpert = await this.expertModel.findOne().sort({ E_id: -1 }).exec();
    const nextid = lastExpert ? lastExpert.E_id + 1 : 1;

    const createdExpert = new this.expertModel({
      ...expert,
      E_id: nextid,
    });
    return createdExpert.save();
  }

  async findAll(): Promise<Expert[]> {
    return this.expertModel.find().exec();
  }

  async findOne(id: string): Promise<Expert> {
    return this.expertModel.findById(id).exec();
  }

  async update(id: string, expert: Expert): Promise<Expert> {
    return this.expertModel.findByIdAndUpdate(id, expert, { new: true }).exec();
  }

  async remove(id: string): Promise<any> {
    return this.expertModel.findByIdAndDelete(id).exec();
  }
} 