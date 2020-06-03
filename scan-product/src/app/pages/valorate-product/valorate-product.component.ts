import { Component, OnInit, ElementRef, ViewChild } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Product } from "~/app/shared/product/product";
import { Valoration } from "~/app/shared/valoration/valoration";
import { ItemSharedDataService } from "~/app/shared/item-shared-data.service";
import { ValorationService } from "~/app/shared/valoration/valoration.service";
import { Observable, Subscription } from "rxjs";
import { DialogUtils } from "~/app/utils/dialog-utils";
import { Config } from "~/app/config";
import { StorageUtils } from "~/app/utils/storage-utils";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    templateUrl: "valorate-product.component.html",
    styleUrls: ['./valorate-product-common.css'],
    providers: [ValorationService]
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
    postValoration$: Observable<any>;
    subscription: Subscription = new Subscription();

    constructor(private _router: RouterExtensions,private _itemSharedData: ItemSharedDataService, 
        private _valorationService: ValorationService) {}
        private store_id;

    ngOnInit() {
        this.product = this._itemSharedData.getItem();
        this.store_id = StorageUtils.getStoreID();
        this.valoration = new Valoration(this.product.id);
        this.valoration.establishment_id = this.store_id;
    }

    valorateProduct() {
        this.showSpinner = true;
        this.valoration.excess_fat = this.excessFatChBx.nativeElement.checked;
        this.valoration.excess_saturated_fat = this.excessSaturatedFatChBx.nativeElement.checked;
        this.valoration.excess_sodium = this.excessSodiumChBx.nativeElement.checked;
        this.valoration.excess_sugar = this.excessSugarChBx.nativeElement.checked;
        this.valoration.on_display = this.onDisplayChBx.nativeElement.checked;
        this.valoration.on_sale = this.onSaleChBx.nativeElement.checked;
        this.postValoration$ = this._valorationService.post(this.valoration);
        this.subscription = this.postValoration$.subscribe(
            (res) => {
                this.showSpinner = false;
                DialogUtils.showAlertDialog('Información',
                'Se ha registrado correctamente las valoraciones de ' + this.product.name,
                () => {
                    this._router.navigate(['/scan-product'])
                });
        },
        (error) => {
            DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, Config.DEFAULT_ERR, () => {
                this.showSpinner = false;
            });
        });
    }
}