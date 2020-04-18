import { Component, OnInit } from "@angular/core";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { Page } from 'tns-core-modules/ui/page';
import { Store } from "~/app/shared/store";
import { DialogUtils } from "~/app/utils/dialog-utils";
import { Router } from "@angular/router";
import { UserSessionService } from "~/app/shared/user/user-session.service";
import { Config } from "~/app/config";
import * as http from 'tns-core-modules/http';
import { User } from "~/app/shared/user/user";
registerElement('CardView', () => CardView);
const firebase = require("nativescript-plugin-firebase");


@Component({
    moduleId: module.id,
    templateUrl: "store-registry.component.html",
    styleUrls: ['./store-registry-common.css'],
})
export class StoreRegistryComponent implements OnInit {
    store: Store;
    logoutUrl = Config.apiUrl + '/users/';
    user: User

    public constructor(private _router: Router, private _page: Page, private _sessionService: UserSessionService) {
        this.store = new Store();
    }

    public ngOnInit() {
        this._page.actionBarHidden = true;
    }


    public registerStore() {
        console.log(this.store.name);
        if(this.store.name !== undefined &&  this.store.name !== ""){
            DialogUtils.showConfirmDialog("Confirmación", "Seguro desea comenzar con el registro para "+ this.store.name, () => this.goToScanProduct())
        }
    }

    public goToScanProduct(){
        this._router.navigate(['/scan-product'])
    }

    logout() {
        this.user = this._sessionService.getSessionUser();
        http.request({
          url: this.logoutUrl + this.user.uid ,
          method: 'DELETE',
          headers: {
            'Authorization': this.user.password,
          }
        }).then((res) => {
          this._sessionService.destroySession();
          firebase.logout();
        }, (err) => {
        });
      }
}