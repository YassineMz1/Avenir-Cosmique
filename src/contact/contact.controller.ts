import { Controller, Get, Post, Body, Param, Put, Delete, UseGuards } from '@nestjs/common';
import { ContactService } from './contact.service';
import { Contact } from './schemas/contact.schema';
import { JwtAuthGuard } from '../user/jwt-auth-guard/jwt-auth.guard';
import { RolesGuard } from '../user/jwt-auth-guard/roles.guard';
import { Roles } from '../user/jwt-auth-guard/roles.decorator';

@Controller('contact')
export class ContactController {
  constructor(private readonly contactService: ContactService) {}

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('CLIENT')
  @Post('add')
  async create(@Body() contact: Contact) {
    return this.contactService.create(contact);
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Get('getall')
  async findAll() {
    return this.contactService.findAll();
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Get('getById/:id')
  async findOne(@Param('id') id: string) {
    return this.contactService.findOne(id);
  }


  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Delete('delete/:id')
  async remove(@Param('id') id: string) {
    await this.contactService.remove(id);
    return { message: 'Contact deleted' };
  }

  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('ADMIN')
  @Post('response/:id')
  async sendResponse(@Param('id') id: string, @Body('reponse') reponse: string) {
    return this.contactService.sendResponse(id, reponse);
  }
} 