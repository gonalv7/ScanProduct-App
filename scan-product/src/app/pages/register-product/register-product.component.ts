import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product";
import { ProductService } from "~/app/shared/product.service";
import { Observable, Subscription } from "rxjs";
registerElement('CardView', () => CardView);
import { setInterval, clearInterval } from "tns-core-modules/timer";
import { DialogUtils } from "~/app/utils/dialog-utils";
import { Config } from "~/app/config";
import { ItemSharedDataService } from "~/app/shared/item-shared-data.service";

@Component({
    moduleId: module.id,
    templateUrl: "register-product.component.html",
    styleUrls: ['./register-product-common.css'],
    providers: [ProductService]
})
export class RegisterProductComponent implements OnInit {
    product: Product;
    postProduct$: Observable<any>;
    subscription: Subscription = new Subscription();
    showSpinner: boolean = false;
    public barcode;
    

    constructor(private _router: RouterExtensions, private _productService: ProductService, private _itemSharedData: ItemSharedDataService) {
        
    }

    ngOnInit() {
        this.product = this._itemSharedData.getItem();
        console.log(this.product);
    }

    getFirstPicture(file: any) {
        this.product.main_photo = file;
    }

    getSecondPicture(file: any) {
        this.product.second_photo = file;
    }

    getThirdPicture(file: any) {
        this.product.third_photo = file;
    }

    createProduct() {
        this.showSpinner = true;
        this.postProduct$ = this._productService.post(this.product);
        this.subscription = this.postProduct$.subscribe(
            (res) => {
                console.log("RESPUESTA"+ JSON.stringify(res));
                this.showSpinner = false;
                DialogUtils.showAlertDialog('Su tip de viaje ha sido enviado',
                'Muchas gracias! El equipo de NoGluten analizará su tip para publicarlo. Podrá verlo en el listado cuando sea aprobado.',
                () => {
                 //   this.onNavBtnTap();
                });
        },
        (error) => {
            DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, Config.DEFAULT_ERR, () => {
           //     this.enabled = true;
                this.showSpinner = false;
             //   this.tapSuggestEffect();
            });
        });
       
        setTimeout(() => {
            this._router.navigate(['/valorate-product'])
        }, 1000);

    }
}