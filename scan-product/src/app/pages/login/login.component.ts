import { Component, OnInit } from "@angular/core";
import { RouterExtensions } from "nativescript-angular/router";
import * as ApplicationSettings from "tns-core-modules/application-settings";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { DialogUtils } from "~/app/utils/dialog-utils";
import { User } from "~/app/shared/user";
registerElement('CardView', () => CardView);

@Component({
    moduleId: module.id,
    selector: "ns-login",
    templateUrl: "login.component.html",
    styleUrls: ['./login-common.css']
})
export class LoginComponent implements OnInit {

    public user: User;

    public constructor(private router: RouterExtensions) {
        this.user = new User();
    }

    public ngOnInit() {
        if(ApplicationSettings.getBoolean("authenticated", false)) {
            this.router.navigate(["/secure"], { clearHistory: true });
        }
    }

    public login() {
        if(this.user.email && this.user.password) {
            //llamar al servicio
        } else {
            DialogUtils.showErrorDialog("Error", "Debe ingresar todos los campos");
        }
    }

}