import * as platform from 'tns-core-modules/platform';
import { StorageUtils } from './storage-utils';
// import { DialogUtils } from './dialog-utils';
import * as utils from "tns-core-modules/utils/utils";

export class PermissionUtils {

  static setCameraPermission(text: string = 'Debe activar el permiso de uso de la cámara',  permission:() => void) {
    const isFirst = StorageUtils.getOpenAppPermissionFirstTime();
    if(platform.isIOS && !isFirst){
        // DialogUtils.showConfirmDialog(text , '¿Desea activarlo?', () => {
        //   utils.openUrl("app-settings:root=APP_NAME");
        // })
      } else {
        if(platform.isIOS){
          StorageUtils.setOpenAppPermissionFirstTime();
        }
        permission();
      }
  }
    
}
