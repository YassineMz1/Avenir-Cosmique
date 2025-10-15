import { Controller, Get, Post, Body, Param, Put, Delete, UseGuards } from '@nestjs/common';
import { ProduitService } from './produit.service';
import { Produit } from './schemas/produit.schema';
import { JwtAuthGuard } from '../user/jwt-auth-guard/jwt-auth.guard';
import { RolesGuard } from '../user/jwt-auth-guard/roles.guard';
import { Roles } from '../user/jwt-auth-guard/roles.decorator';

@Controller('produit')
export class ProduitController {
  constructor(private readonly produitService: ProduitService) {}

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Post('add')
  async create(@Body() produit: Produit) {
    return this.produitService.create(produit);
  }

  @Get('getall')
  async findAll() {
    return this.produitService.findAll();
  }

  @Get('getById/:id')
  async findOne(@Param('id') id: string) {
    return this.produitService.findOne(id);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Put('update/:id')
  async update(@Param('id') id: string, @Body() produit: Produit) {
    return this.produitService.update(id, produit);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Delete('delete/:id')
  async remove(@Param('id') id: string) {
    await this.produitService.remove(id);
    return { message: 'Produit deleted' };
  }
} 