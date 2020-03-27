import { Injectable } from '@angular/core';
import { HttpHeaders } from '@angular/common/http';
// import { UserSessionService } from '../shared/user/user-session.service';

@Injectable()
export class ServiceUtils {

  constructor(/*private _sessionService: UserSessionService*/) { }
  
  getCommonHeaders() {
    const isLogged = /*this._sessionService.isSessionAlive();*/ false;
    let headers = null;
    if (isLogged) {
      const user = /*this._sessionService.getSessionUser();*/ "user";
      headers = new HttpHeaders({
        // 'X-User-Token': user.password,
        // 'X-User-Email': user.email,
        "Content-Type": "application/json"
      })
    } else headers = new HttpHeaders({ "Content-Type": "application/json" });
    return headers;
  }

  parseError(errorResponse: any): string {
    console.log(errorResponse.status);
    if ((400 > errorResponse.status && errorResponse.status >= 500) || !errorResponse.error || !errorResponse.error.error) {
      return 'El servicio no está disponible. Inténtelo más tarde';
    }
    
    if (typeof errorResponse.error.error === 'string') {
      return errorResponse.error.error;
    }

    let errorList: Array<string> = Object.keys(errorResponse.error.error).map(key => {
      return errorResponse.error.error[key].map(msg => {
        return key + ' ' + msg;
      })
    })
    console.log(errorList);

    let errorText = '';
    errorList.forEach((msg, i) => {
      let separator = (i+1 === errorList.length ? '' : '\n\n');
      errorText += msg + separator;
    });
    return errorText;
  }
}