import { Component, OnInit } from "@angular/core";
import { UserSessionService } from "./shared/user/user-session.service";
import { RouterExtensions } from "nativescript-angular/router";

@Component({
    selector: "ns-app",
    template: "<page-router-outlet actionBarVisibility='never'></page-router-outlet>"
})
export class AppComponent implements OnInit {
    user;

    constructor(private router: RouterExtensions, private _sessionService: UserSessionService) {}
    
    ngOnInit() {
        if (this._sessionService.isSessionAlive()) {
            this.router.navigateByUrl("store-registry");
        }
        else {
            this.router.navigateByUrl("login");
        }
    }
 }
