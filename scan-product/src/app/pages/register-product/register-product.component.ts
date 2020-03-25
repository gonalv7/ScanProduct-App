import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    templateUrl: "register-product.component.html",
    styleUrls: ['./register-product-common.css']
})
export class RegisterProductComponent implements OnInit {
    product: Product;

    constructor(private _router: RouterExtensions) {
        
    }

    ngOnInit() {
        this.product = new Product("", "", "", "", null, null, null);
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
    }
}