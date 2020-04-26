import { Component, OnInit } from "@angular/core";
import { UserSessionService } from "./shared/user/user-session.service";
import { RouterExtensions } from "nativescript-angular/router";
import { StorageUtils } from "./utils/storage-utils";

@Component({
    selector: "ns-app",
    template: "<page-router-outlet actionBarVisibility='never'></page-router-outlet>"
})
export class AppComponent implements OnInit {
    
    constructor(private router: RouterExtensions, private _sessionService: UserSessionService) {}
    
    ngOnInit() {
        if (this._sessionService.isSessionAlive()) {
            if(StorageUtils.getStoreName() != "") {
                this.router.navigateByUrl("scan-product");
            } else {
                this.router.navigateByUrl("product-registry");
            }
        }
        else {
            this.router.navigateByUrl("login");
        }
    }
 }
