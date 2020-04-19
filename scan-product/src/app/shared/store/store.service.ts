import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';
import { ServiceUtils } from '~/app/utils/service-util';
import { Config } from '../../config';
import { Store } from './store';


@Injectable()
export class StoreService {
  baseUrl = Config.apiUrl + '/establishments';

  constructor(private _httpClient: HttpClient, private _serviceUtils: ServiceUtils) { }

  post(store: Store): Observable<any> {
    return this._httpClient.post(this.baseUrl, store, { headers: this._serviceUtils.getCommonHeaders(), responseType: 'json' })
      .pipe(
        map((res) => {
          console.log("Res"+res);
          return res;
        })
      );
  }
}
