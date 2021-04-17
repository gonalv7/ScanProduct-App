import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';
import { ServiceUtils } from '~/app/utils/service-util';
import { Config } from '../../config';
import { Valoration } from './valoration';


@Injectable()
export class ValorationService {
  baseUrl = Config.apiUrl + '/valorations';

  constructor(private _httpClient: HttpClient, private _serviceUtils: ServiceUtils) { }

  post(valoration: Valoration): Observable<any> {
    return this._httpClient.post(this.baseUrl, valoration, { headers: this._serviceUtils.getCommonHeaders(), responseType: 'json' })
      .pipe(
        map((res) => {
          return res;
        })
      );
  }
}
