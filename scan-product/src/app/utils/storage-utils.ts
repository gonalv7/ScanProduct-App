import * as appSettings from 'tns-core-modules/application-settings';

export class StorageUtils {

  static setOpenAppFirstTime() {
    appSettings.setBoolean('isFirst', false);
  }

  static getOpenAppFirstTime() {
    return appSettings.getBoolean('isFirst');
  }

  static setOpenAppPermissionFirstTime() {
    appSettings.setBoolean('isPermissionFirst', false);
  }

  static getOpenAppPermissionFirstTime() {
    return appSettings.getBoolean('isPermissionFirst', true);
  }

  static setUser(user: any) {
    appSettings.setString('user', JSON.stringify(user));
  }

  static deleteUser() {
    appSettings.setString('user', '');
  }

  static getUser() {
    return JSON.parse(appSettings.getString('user'));
  }

  static userExists() {
    return (appSettings.getString('user', '') !== '');
  }

  static setStoreName(store:any) {
    appSettings.setString('store', store);
  }

  static getStoreName() {
    return appSettings.getString('store',"");
  }

  static setStoreId(storeID:any) {
    appSettings.setString('storeID', storeID);
  }

  static getStoreID() {
    return appSettings.getString('storeID',"");
  }
}