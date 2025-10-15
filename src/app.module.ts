import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { UserModule } from './user/user.module';
import { CategoryModule } from './category/category.module';
import { FAQModule } from './faq/faq.module';
import { ExpertModule } from './expert/expert.module';
import { ProduitModule } from './produit/produit.module';
import { ContactModule } from './contact/contact.module';
import { TransactionsModule } from './transactions/transactions.module';

@Module({
  imports: [
    MongooseModule.forRoot('mongodb://127.0.0.1:27017/avenire_cosmique'),
    UserModule,
    CategoryModule,
    FAQModule,
    ExpertModule,
    ProduitModule,
    ContactModule,
    TransactionsModule,
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule { }