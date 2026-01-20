import { Injectable } from "@angular/core";

@Injectable()
export class BaseUrlService{
    // Use HTTP for local dev to avoid self-signed cert errors
    private BaseUrl: string = "http://localhost:5113/api/";
    getBaseUrl(): string {
        return this.BaseUrl;
    }

}
