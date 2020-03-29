import { Component, OnInit } from "@angular/core";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { DialogUtils } from "~/app/utils/dialog-utils";
import { User } from "~/app/shared/user";
import { Router } from "@angular/router";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    selector: "ns-login",
    templateUrl: "login.component.html"
})
export class LoginComponent implements OnInit {

    public user: User;

    public constructor(private _router: Router) {
        this.user = new User();
    }

    public ngOnInit() {
    }

    public login() {
        if(this.user.email && this.user.password) {
            this._router.navigate(['/store-registry']);
        } else {
            DialogUtils.showErrorDialog("Error", "Debe ingresar todos los campos");
        }
        // if(this.user.email && this.user.password) {
        //     //llamar al servicio
        // } else {
        //     DialogUtils.showErrorDialog("Error", "Debe ingresar todos los campos");
        // }
    }

}