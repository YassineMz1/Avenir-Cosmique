import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { ProduitController } from './produit.controller';
import { ProduitService } from './produit.service';
import { Produit, ProduitSchema } from './schemas/produit.schema';
import { CategoryModule } from '../category/category.module';
import { ExpertModule } from '../expert/expert.module';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Produit.name, schema: ProduitSchema },
      { name: 'Category', schema: require('../category/schemas/category.schema').CategorySchema },
      { name: 'Expert', schema: require('../expert/schemas/expert.schema').ExpertSchema },
    ]),
    CategoryModule,
    ExpertModule,
  ],
  controllers: [ProduitController],
  providers: [ProduitService],
})
export class ProduitModule {} 