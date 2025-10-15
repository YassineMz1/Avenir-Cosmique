import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Contact, ContactDocument } from './schemas/contact.schema';
import * as nodemailer from 'nodemailer';

@Injectable()
export class ContactService {
  constructor(
    @InjectModel(Contact.name) private contactModel: Model<ContactDocument>,
  ) {}

  async create(contact: Contact): Promise<Contact> {
      // Get next C_id
      const lastContact = await this.contactModel.findOne().sort({ C_id: -1 }).exec();
      const nextid = lastContact ? lastContact.C_id + 1 : 1;
      const createdContact = new this.contactModel({
        ...contact,
        C_id: nextid,
        createdAt: new Date(),
      });
      return createdContact.save();
  }

  async findAll(): Promise<Contact[]> {
    return this.contactModel.find().exec();
  }

  async findOne(id: string): Promise<Contact> {
    return this.contactModel.findById(id).exec();
  }

  async update(id: string, contact: Contact): Promise<Contact> {
    return this.contactModel.findByIdAndUpdate(id, contact, { new: true }).exec();
  }

  async remove(id: string): Promise<any> {
    return this.contactModel.findByIdAndDelete(id).exec();
  }

  async sendResponse(contactId: string, reponse: string): Promise<Contact> {
    const contact = await this.contactModel.findById(contactId).exec();
    if (!contact) throw new Error('Contact not found');
    contact.reponse = reponse;
    await contact.save();
    // Send email to the client
    
    await this.sendEmail(contact.email, reponse);
    return contact;
  }

  private async sendEmail(to: string, reponse: string) {
    // Configure your SMTP transport here
    const transporter = nodemailer.createTransport({
      host: 'smtp.example.com', // Replace with your SMTP host
      port: 587,
      secure: false,
      service: 'gmail',
      auth: {
        user: 'yassinemz569@gmail.com', // Replace with your SMTP user
        pass: 'rbhw lpfc gwrm irbz',    // Replace with your SMTP password
      },
    });

    await transporter.sendMail({
      from: 'support', // Replace with your sender address
      to,
      subject: 'Réponse à votre message',
      text: reponse,
      html: `<p>${reponse}</p>`,
    });
  }
} 