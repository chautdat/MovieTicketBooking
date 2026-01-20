import { Injectable } from "@angular/core";
import { BaseUrlService } from "./baseUrl.service";
import { HttpClient } from "@angular/common/http";
import { lastValueFrom } from "rxjs";

@Injectable()
export class CinemaService{
    constructor(
        private baseUrlService: BaseUrlService,
        private httpClient: HttpClient
    ){}
    async findAll() : Promise<any>{
        return await lastValueFrom(this .httpClient.get(this.baseUrlService.getBaseUrl()
        + 'cinema/findAll'));
    }

    async update(cinema: any): Promise<any> {
        return await lastValueFrom(
          this.httpClient.put(this.baseUrlService.getBaseUrl() + 'cinema/update', cinema)
        );
    }

    async delete(id: number): Promise<any> {
        return await lastValueFrom(
          this.httpClient.delete(this.baseUrlService.getBaseUrl() + 'cinema/delete/' + id)
        );
    }

    async create(cinema: any): Promise<any> {
        return await lastValueFrom(
          this.httpClient.post(this.baseUrlService.getBaseUrl() + 'cinema/create', cinema)
        );
    }
   
}
