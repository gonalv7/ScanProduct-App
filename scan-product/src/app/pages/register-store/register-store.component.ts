import { Component, OnInit } from "@angular/core";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Page } from 'tns-core-modules/ui/page';
import { Store } from "~/app/shared/store/store";
import { DialogUtils } from "~/app/utils/dialog-utils";
import { UserSessionService } from "~/app/shared/user/user-session.service";
import { Config } from "~/app/config";
import * as http from 'tns-core-modules/http';
import { User } from "~/app/shared/user/user";
import { Observable, Subscription } from "rxjs";
import { StoreService } from "~/app/shared/store/store.service";
import { ItemSharedDataService } from "~/app/shared/item-shared-data.service";
import { StorageUtils } from "~/app/utils/storage-utils";
import { RouterExtensions } from "nativescript-angular/router";
registerElement('CardView', () => CardView);
const firebase = require("nativescript-plugin-firebase");


@Component({
    moduleId: module.id,
    templateUrl: "register-store.component.html",
    styleUrls: ['./register-store-common.css'],
})
export class RegisterStoreComponent implements OnInit {
    store: Store;
    logoutUrl = Config.apiUrl + '/users';
    user: User
    postStore$: Observable<any>;
    subscription: Subscription = new Subscription();
    showSpinner: boolean = false;

    public constructor(private _routerExtensions: RouterExtensions, private _page: Page, private _sessionService: UserSessionService,
        private _storeService: StoreService, private _itemSharedData: ItemSharedDataService) {
        this.store = new Store();
    }

    public ngOnInit() {
        this._page.actionBarHidden = true;
    }


    public registerStore() {
        if (this.store.name !== undefined && this.store.name !== "") {
            DialogUtils.showConfirmDialog("Confirmación", "¿Seguro desea comenzar con el registro para " + this.store.name+"?", () => this.createStore())
        }
    }

    logoutConfirmation() {
        DialogUtils.showConfirmDialog("Confirmación", "¿Seguro desea cerrar la sesión?", () => this.logout())
    }

    logout() {
        this.showSpinner = true;
        this.user = this._sessionService.getSessionUser();
        http.request({
            url: this.logoutUrl,
            method: 'DELETE',
            headers: {
                'Authorization': this.user.password,
                'UserID': this.user.uid,
            }
        }).then((res) => {
            this._sessionService.destroySession();
            firebase.logout();
            this.showSpinner = false;
            this._routerExtensions.navigate(['/login'], { clearHistory: true });
        }, (err) => {
        });
    }

    createStore() {
        this.showSpinner = true;
        this.postStore$ = this._storeService.post(this.store);
        this.subscription = this.postStore$.subscribe(
            (res) => {
                this.showSpinner = false;
                DialogUtils.showAlertDialog('Información',
                    'Se ha registrado el local',
                    () => {
                        StorageUtils.setStoreName(this.store.name);
                        StorageUtils.setStoreId(res["id"]);
                        this.goToScanProduct()
                    });
            },
            (error) => {
                this.showSpinner = false;
                DialogUtils.showAlertDialog(Config.DEFAULT_TITLE, "", () => {
                });
            });
    }

    public goToScanProduct() {
        this._routerExtensions.navigate(['/scan-product'], { clearHistory: true });
    }
}