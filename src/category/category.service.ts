import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Category, CategoryDocument } from './schemas/category.schema';

@Injectable()
export class CategoryService {
  constructor(
    @InjectModel(Category.name) private categoryModel: Model<CategoryDocument>,
  ) {}

  async create(category: Category): Promise<Category> {
    const lastCategory = await this.categoryModel.findOne().sort({ C_id: -1 }).exec();
    const nextid = lastCategory ? lastCategory.C_id + 1 : 1;

    const createdCategory = new this.categoryModel({
      ...category,
      C_id: nextid,
    });
    return createdCategory.save();
    
  }

  async findAll(): Promise<Category[]> {
    return this.categoryModel.find().exec();
  }

  async findOne(id: string): Promise<Category> {
    return this.categoryModel.findById(id).exec();
  }

  async update(id: string, category: Category): Promise<Category> {
    return this.categoryModel.findByIdAndUpdate(id, category, { new: true }).exec();
  }

  async remove(id: string): Promise<any> {
    return this.categoryModel.findByIdAndDelete(id).exec();
  }
} 