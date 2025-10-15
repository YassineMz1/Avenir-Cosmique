import { Controller, Get, Post, Body, Param, Put, Delete, UseGuards } from '@nestjs/common';
import { FAQService } from './faq.service';
import { FAQ } from './schemas/faq.schema';
import { JwtAuthGuard } from '../user/jwt-auth-guard/jwt-auth.guard';
import { RolesGuard } from '../user/jwt-auth-guard/roles.guard';
import { Roles } from '../user/jwt-auth-guard/roles.decorator';

@Controller('faq')
export class FAQController {
  constructor(private readonly faqService: FAQService) {}

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Post('add')
  async create(@Body() faq: FAQ) {
    return this.faqService.create(faq);
  }

  @Get('getall')
  async findAll() {
    return this.faqService.findAll();
  }

  @Get('getById/:id')
  async findOne(@Param('id') id: string) {
    return this.faqService.findOne(id);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Put('update/:id')
  async update(@Param('id') id: string, @Body() faq: FAQ) {
    return this.faqService.update(id, faq);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Delete('delete/:id')
  async remove(@Param('id') id: string) {
    await this.faqService.remove(id);
    return { message: 'FAQ deleted' };
  }
} 