import { Component, OnInit, ElementRef, ViewChild } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product";
import { Valoration } from "~/app/shared/valoration";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    templateUrl: "valorate-product.component.html",
    styleUrls: ['./valorate-product-common.css']
})
export class ValorateProductComponent implements OnInit {
    product: Product;
    valoration: Valoration;
    image: any = "~/assets/default-no-image.png";
    @ViewChild('CB1', {static: false}) excessFatChBx: ElementRef;
    @ViewChild('CB2', {static: false}) excessSaturatedFatChBx: ElementRef;
    @ViewChild('CB3', {static: false}) excessSodiumChBx: ElementRef;
    @ViewChild('CB4', {static: false}) excessSugarChBx: ElementRef;
    @ViewChild('CB5', {static: false}) onDisplayChBx: ElementRef;
    @ViewChild('CB6', {static: false}) onSaleChBx: ElementRef;
    showSpinner: boolean = false;

    constructor(private _router: RouterExtensions) {
        
    }

    ngOnInit() {
        this.valoration = new Valoration("this.product.id");
    }

    valorateProduct() {
        this.valoration.excessFat = this.excessFatChBx.nativeElement.checked;
        this.valoration.excessSaturatedFat = this.excessSaturatedFatChBx.nativeElement.checked;
        this.valoration.excessSodium = this.excessSodiumChBx.nativeElement.checked;
        this.valoration.excessSugar = this.excessSugarChBx.nativeElement.checked;
        this.valoration.onDisplay = this.onDisplayChBx.nativeElement.checked;
        this.valoration.onSale = this.onSaleChBx.nativeElement.checked;

        console.log(JSON.stringify(this.valoration));
        this.showSpinner = true;

        setTimeout(() => {
            this._router.navigate(['/scan-product'])
        }, 1000);
    }
}