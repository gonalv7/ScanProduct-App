import * as dialogs from "tns-core-modules/ui/dialogs";
import { TNSFancyAlert, TNSFancyAlertButton } from "nativescript-fancyalert";
import * as platform from 'tns-core-modules/platform';

export class DialogUtils {

  static showAlertDialog(title: string, message: string, onOKPress?) {
    if(platform.isIOS) {
      TNSFancyAlert.showSuccess(
        title,
        message,
        "OK"
      ).then(()=> {
        if (onOKPress) {
          onOKPress();
        }
      });
    } else {
    dialogs.alert({
      title: title,
      message: message,
      okButtonText: 'OK'
    }).then(() => {
      if (onOKPress) {
        onOKPress();
      }
    });
   }
  }

  static showErrorDialog(title: string, message: string, onOKPress?) {
    if(platform.isIOS) {
      TNSFancyAlert.showError(
        title,
        message,
        "OK"
      ).then(()=> {
        if (onOKPress) {
          onOKPress();
        }
      });
    } else {
    dialogs.alert({
      title: title,
      message: message,
      okButtonText: 'OK'
    }).then(() => {
      if (onOKPress) {
        onOKPress();
      }
    });
   }
  }

  static showConfirmDialog(title: string, message: string, onOKPress?) {
    if(platform.isIOS) {
      let buttons = [
        new TNSFancyAlertButton({
          label: "Sí",
          action: () => {
            onOKPress();
          }
        })];

      TNSFancyAlert.showQuestion(
        title,
        message,
        "No",
        null,
        null,
        buttons
      );
    } else {
      dialogs.confirm({
        title: title,
        message: message,
        okButtonText: 'Sí',
        cancelButtonText: 'No',
      }).then(result => {
        if (result && onOKPress) {
          onOKPress();
        }
      });
  }
 }
}
