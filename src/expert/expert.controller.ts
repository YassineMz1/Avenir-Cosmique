import { Controller, Get, Post, Body, Param, Put, Delete, UseGuards } from '@nestjs/common';
import { ExpertService } from './expert.service';
import { Expert } from './schemas/expert.schema';
import { JwtAuthGuard } from '../user/jwt-auth-guard/jwt-auth.guard';
import { RolesGuard } from '../user/jwt-auth-guard/roles.guard';
import { Roles } from '../user/jwt-auth-guard/roles.decorator';

@Controller('expert')
export class ExpertController {
  constructor(private readonly expertService: ExpertService) {}

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Post('add')
  async create(@Body() expert: Expert) {
    return this.expertService.create(expert);
  }

  @Get('getall')
  async findAll() {
    return this.expertService.findAll();
  }

  @Get('names')
  async getNames() {
    const experts = await this.expertService.findAll();
    return experts.map(exp => exp.nom);
  }

  @Get('getById/:id')
  async findOne(@Param('id') id: string) {
    return this.expertService.findOne(id);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Put('update/:id')
  async update(@Param('id') id: string, @Body() expert: Expert) {
    return this.expertService.update(id, expert);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Delete('delete/:id')
  async remove(@Param('id') id: string) {
    await this.expertService.remove(id);
    return { message: 'Expert deleted' };
  }
} 