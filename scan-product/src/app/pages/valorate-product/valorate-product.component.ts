import { Component, OnInit, ElementRef, ViewChild } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    templateUrl: "valorate-product.component.html",
    styleUrls: ['./valorate-product-common.css']
})
export class ValorateProductComponent implements OnInit {
    product: Product;
    image: any = "~/assets/default-no-image.png";
    @ViewChild('CB1', {static: false}) excessFatChBx: ElementRef;
    @ViewChild('CB2', {static: false}) excessSaturatedFatChBx: ElementRef;
    @ViewChild('CB3', {static: false}) excessSodiumChBx: ElementRef;
    @ViewChild('CB4', {static: false}) excessSugarChBx: ElementRef;
    @ViewChild('CB5', {static: false}) onDisplayChBx: ElementRef;
    @ViewChild('CB6', {static: false}) onSaleChBx: ElementRef;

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

    valorateProduct() {
        console.log('checked prop value = ' + this.excessFatChBx.nativeElement.checked);
    }
}