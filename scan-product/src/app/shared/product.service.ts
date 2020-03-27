import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';
import { ServiceUtils } from '~/app/utils/service-util';
import { Config } from '../config';
import { Product } from './product';


@Injectable()
export class ProductService {
  baseUrl = Config.apiUrl + '/products';

  constructor(private _httpClient: HttpClient, private _serviceUtils: ServiceUtils) { }

  getByBarcode(barcode: string): Observable<any> {
    return this._httpClient.get<any>(this.baseUrl + '?barcode=' + barcode, { headers: this._serviceUtils.getCommonHeaders() })
      .pipe(
        map((product: Product) => {
          const fileName = (product.first_file_name !== '' ? product.first_file_name : Config.NO_IMAGE_NAME);
          return new Product(product.barcode, product.id, product.name, fileName);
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
