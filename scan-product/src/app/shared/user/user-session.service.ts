import { Injectable } from '@angular/core';
import { User } from './user';
import { StorageUtils } from '../../utils/storage-utils';
import { DialogUtils } from '~/app/utils/dialog-utils';
import { RouterExtensions } from 'nativescript-angular/router';

@Injectable()
export class UserSessionService {
  private nextRoute = '';

  constructor(private _routerExtensions: RouterExtensions) { }

  createSession(user: User) {
    StorageUtils.setUser(user);
  }

  destroySession() {
    StorageUtils.deleteUser();
  }

  getSessionUser() {
    const userObject = StorageUtils.getUser();
    return userObject;
  }
  
  cleanRoutes() {
    this.nextRoute = '';
  }

  isSessionAlive() {
    return StorageUtils.userExists();
  }

}
