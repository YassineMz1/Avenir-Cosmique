import { Controller, Get, Post, Body, Param, Put, Delete, UseGuards } from '@nestjs/common';
import { CategoryService } from './category.service';
import { Category } from './schemas/category.schema';
import { JwtAuthGuard } from '../user/jwt-auth-guard/jwt-auth.guard';
import { RolesGuard } from '../user/jwt-auth-guard/roles.guard';
import { Roles } from '../user/jwt-auth-guard/roles.decorator';

@Controller('category')
export class CategoryController {
  constructor(private readonly categoryService: CategoryService) {}

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Post('add')
  async create(@Body() category: Category) {
    return this.categoryService.create(category);
  }

  @Get('getall')
  async findAll() {
    return this.categoryService.findAll();
  }

  @Get('names')
  async getNames() {
    const categories = await this.categoryService.findAll();
    return categories.map(cat => cat.nom);
  }

  @Get('getById/:id')
  async findOne(@Param('id') id: string) {
    return this.categoryService.findOne(id);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Put('update/:id')
  async update(@Param('id') id: string, @Body() category: Category) {
    return this.categoryService.update(id, category);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Delete('delete/:id')
  async remove(@Param('id') id: string) {
    await this.categoryService.remove(id);
    return { message: 'Category deleted' };

  }
} 