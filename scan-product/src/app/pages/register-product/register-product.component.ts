import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product/product";
import { ProductService } from "~/app/shared/product/product.service";
import { Observable, Subscription } from "rxjs";
registerElement('CardView', () => CardView);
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
    created: boolean = false;
    buttonText: string = "Guardar";

    constructor(private _routerExtensions: RouterExtensions, private _productService: ProductService, private _itemSharedData: ItemSharedDataService) {
        
    }

    ngOnInit() {
        this.product = this._itemSharedData.getItem();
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
        if (this.product.name !== undefined && this.product.name !== "") {
            this.showSpinner = true;
            this.postProduct$ = this._productService.post(this.product);
            this.subscription = this.postProduct$.subscribe(
                (res) => {
                    this.product = new Product("", "", "", null, null, null);
                    this.product.id = res.id;
                    this.product.main_photo_url = res.main_photo;
                    this._itemSharedData.setItem(this.product);
                    DialogUtils.showAlertDialog('Información',
                    'Producto registrado correctamente.',
                    () => {
                        this.created = true;
                        this.buttonText = "Producto ya registrado";
                        this.showSpinner = false;
                        this._routerExtensions.back();
                        setTimeout(() => {
                            this._routerExtensions.navigate(['/valorate-product']);
                        }, 1000)
                    });
            },
            (error) => {
                DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, Config.DEFAULT_ERR, () => {
                    this.showSpinner = false;
                });
            });
        }
        else {
            DialogUtils.showAlertDialog('Advertencia', 'Debe ingresar nombre de producto');
        }
    }
}