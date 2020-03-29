import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Page } from 'tns-core-modules/ui/page';
import { BarcodeScanner } from 'nativescript-barcodescanner';
import { DialogUtils } from "~/app/utils/dialog-utils";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    templateUrl: "scan-product.component.html",
    styleUrls: ['./scan-product-common.css'],
})
export class ScanProductComponent implements OnInit {

    private barcodeScanner: BarcodeScanner;


    public constructor(private router: RouterExtensions, private _page: Page,) {
        this.barcodeScanner = new BarcodeScanner();
    }

    public ngOnInit() {
        this._page.actionBarHidden = true;
    }

    public scanProduct() {
        this.barcodeScanner.available().then((available) => {
          if (available) {
            this.barcodeScanner.hasCameraPermission().then((granted) => {
              if (!granted) {
                //PermissionUtils.setCameraPermission('Debe activar el permiso de uso de la cámara', () => this.barcodeScanner.requestCameraPermission());
              }
            });
          }
        });
        this.barcodeScanner.scan({
          formats: 'EAN_13, EAN_8',
          cancelLabel: 'Cancelar ',
          beepOnScan: true,
          resultDisplayDuration: 0,
          preferFrontCamera: false,
          showFlipCameraButton: true,
          showTorchButton: true,
        }).then(
          (result) => {
             this.router.navigateByUrl("/register-product");
          },
          (error) => {
          }
        );
      }
}