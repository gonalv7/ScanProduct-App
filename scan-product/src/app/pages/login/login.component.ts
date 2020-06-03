import { Component, OnInit } from "@angular/core";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { DialogUtils } from "~/app/utils/dialog-utils";
import { User } from "~/app/shared/user/user";
import { Config } from '../../config';
import * as http from 'tns-core-modules/http';
import { UserSessionService } from "~/app/shared/user/user-session.service";
import { RouterExtensions } from "nativescript-angular/router";
registerElement('CardView', () => CardView);
const firebase = require("nativescript-plugin-firebase");

@Component({
    moduleId: module.id,
    selector: "ns-login",
    templateUrl: "login.component.html",
    styleUrls: ['./login-common.css'],
})
export class LoginComponent implements OnInit {

    public user: User;
    loginUrl = Config.apiUrl + '/users/';
    showSpinner = false;

    public constructor(private _routerExtensions: RouterExtensions, private _sessionService: UserSessionService) {
        this.user = new User();
    }

    public ngOnInit() {
    }

    public login() {
        this.showSpinner = true;
        if (this.user.email && this.user.password) {
            firebase.login(
                {
                    type: firebase.LoginType.PASSWORD,
                    passwordOptions: {
                        email: this.user.email,
                        password: this.user.password
                    }
                })
                .then(res => {
                    firebase.getAuthToken({
                        forceRefresh: false
                    }).then((resAuth) => {
                        http.request({
                            url: this.loginUrl + res.uid,
                            method: "GET",
                            headers: { "Authorization": "Bearer " + resAuth.token }
                        }).then(
                            (res2) => {
                                if (res2.statusCode == 200) {
                                    this.user.password = res2.content.toJSON()['token']
                                    this.user.email = this.user.email
                                    this.user.uid = res.uid
                                    this.createUserSession(this.user);
                                    
                                    this.showSpinner = false;
                                    this._routerExtensions.navigate(['/store-registry'], { clearHistory: true });
                                    
                                } else {
                                    DialogUtils.showErrorDialog("Error", 'No se pudo autenticar el usuario.');
                                    this.showSpinner = false;
                                }
                            },
                            (err) => {
                                console.log('Error getting user info: ' + err);
                                DialogUtils.showAlertDialog("Informacion", 'El servicio no está disponible. Inténtelo más tarde');
                                this.showSpinner = false;
                            });
                    },
                    (errorMessage) => {
                        this.showSpinner = false;
                        console.log("Auth result retrieval error: " + errorMessage);
                    });
                })
                .catch(error => {
                    DialogUtils.showErrorDialog("Error", "Usuario o contraseña incorrecta");
                    this.user.password = "";
                    this.showSpinner = false;
                });
        } else {
            DialogUtils.showErrorDialog("Error", "Debe ingresar todos los campos");
            this.showSpinner = false;
        }
    }

    createUserSession(user: User) {
        this._sessionService.createSession(user);
    }

}