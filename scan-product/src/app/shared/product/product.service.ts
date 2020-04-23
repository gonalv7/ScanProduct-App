import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';
import { ServiceUtils } from '~/app/utils/service-util';
import { Config } from '../../config';
import { Product } from './product';


@Injectable()
export class ProductService {
  baseUrl = Config.apiUrl + '/products';

  constructor(private _httpClient: HttpClient, private _serviceUtils: ServiceUtils) { }

  getByBarcode(barcode: string): Observable<any> {
    return this._httpClient.get<any>(this.baseUrl + '/' + barcode, { headers: this._serviceUtils.getCommonHeaders() })
      .pipe(
        map((res) => {
          if(res[0] != undefined){
          var product = res[0];
          return new Product(barcode, product["id"], product["name"],null,null,null,product["main_photo"]);
          } else return new Product(barcode)
        })
      );
  }

  post(product: Product): Observable<any> {
    return this._httpClient.post(this.baseUrl, product, { headers: this._serviceUtils.getCommonHeaders(), responseType: 'json' })
      .pipe(
        map((res) => {
          return res;
        })
      );
  }
}
