import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product";
import { ProductService } from "~/app/shared/product.service";
import { Observable, Subscription } from "rxjs";
registerElement('CardView', () => CardView);
import { setInterval, clearInterval } from "tns-core-modules/timer";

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

    constructor(private _router: RouterExtensions, private _productService: ProductService) {
        
    }

    ngOnInit() {
        this.product = new Product("");
    }

    getFirstPicture(file: any) {
        this.product.first_file = file;
    }

    getSecondPicture(file: any) {
        this.product.second_file = file;
    }

    getThirdPicture(file: any) {
        this.product.third_file = file;
    }

    createProduct() {
        console.log(JSON.stringify(this.product));

        // this.postProduct$ = this._productService.post(this.product);


        // this.subscription = this.postProduct$.subscribe(
        //     () => {
        //         this.isLoading = false;
        //         DialogUtils.showAlertDialog('Su tip de viaje ha sido enviado',
        //         'Muchas gracias! El equipo de NoGluten analizará su tip para publicarlo. Podrá verlo en el listado cuando sea aprobado.',
        //         () => {
        //             this.onNavBtnTap();
        //         });
        // },
        // (error) => {
        //     DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, this._serviceUtils.parseError(error), () => {
        //         this.enabled = true;
        //         this.isLoading = false;
        //         this.tapSuggestEffect();
        //     });
        // });
        this.showSpinner = true;
        setTimeout(() => {
            this._router.navigate(['/valorate-product'])
        }, 1000);

    }
}