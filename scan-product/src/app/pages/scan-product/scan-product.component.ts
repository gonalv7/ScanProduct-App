import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Page } from 'tns-core-modules/ui/page';
import { BarcodeScanner } from 'nativescript-barcodescanner';
import { DialogUtils } from "~/app/utils/dialog-utils";
import * as http from 'tns-core-modules/http/http';
import { Observable, Subscription } from "rxjs";
import { ProductService } from "~/app/shared/product/product.service";
import { Config } from "~/app/config";
import { Product } from "~/app/shared/product/product";
import { ItemSharedDataService } from "~/app/shared/item-shared-data.service";
import { StorageUtils } from "~/app/utils/storage-utils";
registerElement('CardView', () => CardView);

@Component({
  moduleId: module.id,
  templateUrl: "scan-product.component.html",
  styleUrls: ['./scan-product-common.css'],
  providers: [ProductService]
})
export class ScanProductComponent implements OnInit {
  getProduct$: Observable<any>;
  subscription: Subscription = new Subscription();
  private barcodeScanner: BarcodeScanner;
  product: Product;
  showSpinner: boolean = false;
  storeName =  "Local: " + StorageUtils.getStoreName() 


  public constructor(private router: RouterExtensions, private _page: Page,
    private _productService: ProductService, private _itemSharedData: ItemSharedDataService) {
    this.barcodeScanner = new BarcodeScanner();
  }

  public ngOnInit() {
    this._page.actionBarHidden = true;
    console.log(this.storeName);
  }

  public scanProduct() {
    //  this.getProductByCode("7730400002298");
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
        this.getProductByCode(result.text);
      },
      (error) => {
      }
    );
  }

  getProductByCode(code) {
    this.showSpinner = true;

    this.getProduct$ = this._productService.getByBarcode(code);

    this.subscription = this.getProduct$.subscribe(
      (res) => {
        if (res["name"] == "") {
          this.showSpinner = false;
          this.product = new Product(code, "", "", null, null, null);
          this._itemSharedData.setItem(this.product);
          DialogUtils.showAlertDialog("Producto no encontrado", "Deberá registrarlo para continuar con el proceso", () => {
            this.router.navigateByUrl("/register-product");
          });
        } else {
          this.showSpinner = false;
          this.product = res;
          this._itemSharedData.setItem(this.product);
          DialogUtils.showAlertDialog("Información", "Producto encontrado", () => {
            this.router.navigateByUrl("/valorate-product");
          });
        }
      },
      (error) => {
        this.showSpinner = false;
        console.log(error);
        DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, Config.DEFAULT_ERR, () => {
        });
      });
  }

  finishRegister(){
    DialogUtils.showConfirmDialog("Confirmación", "¿Seguro desea finalizar el registro?", () => {
      StorageUtils.setStoreName("");
      StorageUtils.setStoreId("");
      this.router.navigateByUrl("/store-registry", { clearHistory: true });
    })
  }
}