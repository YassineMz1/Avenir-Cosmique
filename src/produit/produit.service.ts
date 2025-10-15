import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Produit, ProduitDocument } from './schemas/produit.schema';
import { Category, CategoryDocument } from '../category/schemas/category.schema';
import { Expert, ExpertDocument } from '../expert/schemas/expert.schema';

@Injectable()
export class ProduitService {
  constructor(
    @InjectModel(Produit.name) private produitModel: Model<ProduitDocument>,
    @InjectModel(Category.name) private categoryModel: Model<CategoryDocument>,
    @InjectModel(Expert.name) private expertModel: Model<ExpertDocument>,
  ) {}

  async create(produit: any): Promise<Produit> {
    let categoryId = produit.category;
    let voyantId = produit.voyant;

    if (typeof categoryId === 'string') {
      const categoryDoc = await this.categoryModel.findOne({ nom: categoryId });
      if (!categoryDoc) throw new Error('Category not found');
      categoryId = [categoryDoc._id];
    } else if (Array.isArray(categoryId) && typeof categoryId[0] === 'string') {
      const categoryDoc = await this.categoryModel.findOne({ nom: categoryId[0] });
      if (!categoryDoc) throw new Error('Category not found');
      categoryId = [categoryDoc._id];
    }

    if (typeof voyantId === 'string') {
      const voyantDoc = await this.expertModel.findOne({ nom: voyantId });
      if (!voyantDoc) throw new Error('Voyant not found');
      voyantId = [voyantDoc._id];
    } else if (Array.isArray(voyantId) && typeof voyantId[0] === 'string') {
      const voyantDoc = await this.expertModel.findOne({ nom: voyantId[0] });
      if (!voyantDoc) throw new Error('Voyant not found');
      voyantId = [voyantDoc._id];
    }

    const lastProduit = await this.produitModel.findOne().sort({ P_id: -1 }).exec();
    const nextid = lastProduit ? lastProduit.P_id + 1 : 1;

    const createdProduit = new this.produitModel({
      ...produit,
      category: categoryId,
      voyant: voyantId,
      P_id: nextid,
    });
    return createdProduit.save();
  }

  async findAll(): Promise<any[]> {
    const produits = await this.produitModel.find().populate('category').populate('voyant').exec();
    return produits.map(prod => ({
      ...prod.toObject(),
      category: prod.category.map((cat: any) => cat.nom),
      voyant: prod.voyant.map((exp: any) => exp.nom),
    }));
  }

  async findOne(id: string): Promise<any> {
    const prod = await this.produitModel.findById(id).populate('category').populate('voyant').exec();
    if (!prod) return null;
    return {
      ...prod.toObject(),
      category: prod.category.map((cat: any) => cat.nom),
      voyant: prod.voyant.map((exp: any) => exp.nom),
    };
  }

  async update(id: string, produit: any): Promise<any> {
    let categoryId = produit.category;
    let voyantId = produit.voyant;

    if (typeof categoryId === 'string') {
      const categoryDoc = await this.categoryModel.findOne({ nom: categoryId });
      if (!categoryDoc) throw new Error('Category not found');
      categoryId = [categoryDoc._id];
    } else if (Array.isArray(categoryId) && typeof categoryId[0] === 'string') {
      const categoryDoc = await this.categoryModel.findOne({ nom: categoryId[0] });
      if (!categoryDoc) throw new Error('Category not found');
      categoryId = [categoryDoc._id];
    }

    if (typeof voyantId === 'string') {
      const voyantDoc = await this.expertModel.findOne({ nom: voyantId });
      if (!voyantDoc) throw new Error('Voyant not found');
      voyantId = [voyantDoc._id];
    } else if (Array.isArray(voyantId) && typeof voyantId[0] === 'string') {
      const voyantDoc = await this.expertModel.findOne({ nom: voyantId[0] });
      if (!voyantDoc) throw new Error('Voyant not found');
      voyantId = [voyantDoc._id];
    }

    const updatedProduit = await this.produitModel.findByIdAndUpdate(
      id, 
      { ...produit, category: categoryId, voyant: voyantId }, 
      { new: true }
    ).populate('category').populate('voyant').exec();

    if (!updatedProduit) return null;
    
    return {
      ...updatedProduit.toObject(),
      category: updatedProduit.category.map((cat: any) => cat.nom),
      voyant: updatedProduit.voyant.map((exp: any) => exp.nom),
    };
  }

  async remove(id: string): Promise<any> {
    
    return this.produitModel.findByIdAndDelete(id).exec();

  }
} 