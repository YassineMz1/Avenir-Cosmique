import { Controller, Post, Param, Body, Get } from '@nestjs/common';
import { TransactionsService } from './transactions.service';
import {
  ApiError,
  CheckoutPaymentIntent,
  Client,
  Environment,
  LogLevel,
  OrderRequest,
  OrdersController,
  PaymentsController,
} from "@paypal/paypal-server-sdk";

const {
  PAYPAL_CLIENT_ID,
  PAYPAL_CLIENT_SECRET,
} = process.env;


@Controller('transactions')
export class TransactionsController {
  private readonly client: Client;

  constructor(private readonly transactionsService: TransactionsService) {
    this.client = new Client({
      clientCredentialsAuthCredentials: {
        oAuthClientId: PAYPAL_CLIENT_ID,
        oAuthClientSecret: PAYPAL_CLIENT_SECRET,
      },
      timeout: 0,
      environment: Environment.Sandbox,
      logging: {
        logLevel: LogLevel.Info,
        logRequest: { logBody: true },
        logResponse: { logHeaders: true },
      },
    });
  }

  @Post('trigger')
  createPending(@Body() body) {
    return this.transactionsService.createPendingTransaction(body);
  }


  @Post('prepare-checkout')
  async PrepareCheckout(
    @Body("value") value: string,
    @Body("description") description: string,
  ) {
    const payload: OrderRequest = {
      intent: CheckoutPaymentIntent.Capture,
      purchaseUnits: [
        {
          description,
          amount: {
            currencyCode: "EUR",
            value: value,
          },
        },
      ],
    };

    try {
      const orderCtr = new OrdersController(this.client);

      const { body } = await orderCtr.createOrder({
        body: payload,
        prefer: "return=representation",
        paypalRequestId: makeRandom16CharacterString(),
      });

      const order = JSON.parse(body.toString());

      const approveLink = order.links.find(link => link.rel === "approve")?.href;

      return {
        orderID: order.id,
        status: order.status,
        href: approveLink,
      };
    } catch (error) {
      console.error(error);
      return { error: error.message || error.toString() };
    }
  }


  @Post('card-payment')
  async cardPayment(@Body() paymentDto: PaymentDto) {
    const payload: OrderRequest = {
      intent: CheckoutPaymentIntent.Capture,
      purchaseUnits: [
        {
          amount: {
            currencyCode: "EUR",
            value: paymentDto.amount,
          },
        },
      ],
      paymentSource: {
        card: paymentDto.card
      }
    };

    try {
      let orderCtr = (new OrdersController(this.client));

      const { body, ...httpResponse } = await orderCtr.createOrder({
        body: payload,
        prefer: "return=minimal",
        paypalRequestId: makeRandom16CharacterString(),
      });
      return { status: "SUCCESS" }
    } catch (error) {
      console.error(error);
      return { error: error.message || error.toString() };
    }
  }



}

interface PaymentDto {
  amount: string;
  card: {
    number: string;
    expiry: string;
    securityCode: string;
    name: string;
    billingAddress: {
      addressLine1: string;
      adminArea2: string;
      adminArea1: string;
      postalCode: string;
      countryCode: string;
      phoneNumber: string;
    };
  };
}

function makeRandom16CharacterString() {
  const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  let result = '';
  for (let i = 0; i < 16; i++) {
    const randomIndex = Math.floor(Math.random() * characters.length);
    result += characters[randomIndex];
  }
  return result;
}