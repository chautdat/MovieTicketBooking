import { Injectable } from "@angular/core";
import { BaseUrlService } from "./baseUrl.service";
import { HttpClient } from "@angular/common/http";
import { lastValueFrom } from "rxjs";
import { Payment } from "../models/payment.model";

@Injectable()
export class PaymentService{
    constructor(
        private baseUrlService: BaseUrlService,
        private httpClient: HttpClient
    ){}
    public status: boolean =  false;
    async create(payment: Payment) : Promise<any>{
        return await lastValueFrom(this .httpClient.post(this.baseUrlService.getBaseUrl()
        + 'payment/create', payment));
    }

    async findById(id: number) : Promise<any>{
        return await lastValueFrom(this .httpClient.get(this.baseUrlService.getBaseUrl()
        + 'payment/findById/' + id));
    }
    async sendMail(email: any) : Promise<any>{
        return await lastValueFrom(this .httpClient.post(this.baseUrlService.getBaseUrl()
        + 'payment/sendMail', email));
    }
    async sendSMS(sms: any) : Promise<any>{
        return await lastValueFrom(this .httpClient.get(this.baseUrlService.getBaseUrl()
        + 'payment/sendSMS?body=' + sms));
    }

    async createZaloPayOrder(payload: any): Promise<any> {
        return await lastValueFrom(this.httpClient.post(
            this.baseUrlService.getBaseUrl() + 'payment/zalopay/create', payload));
    }
    
    async getHistoryByEmail(email: string): Promise<any> {
        return await lastValueFrom(this.httpClient.get(
            this.baseUrlService.getBaseUrl() + 'payment/history', {
                params: { email }
            }));
    }
    
    async findByTransaction(transNo: string): Promise<any> {
        return await lastValueFrom(this.httpClient.get(
            this.baseUrlService.getBaseUrl() + 'payment/by-transaction/' + transNo));
    }
    
    paymentService(_status: boolean){
        this.status = _status;
    }
    isPassed(){
        return this.status;
    }
}
