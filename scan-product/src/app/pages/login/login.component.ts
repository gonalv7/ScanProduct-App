import { Component, OnInit } from "@angular/core";
import { registerElement } from 'nativescript-angular/element-registry';
import { CardView } from '@nstudio/nativescript-cardview';
import { DialogUtils } from "~/app/utils/dialog-utils";
import { User } from "~/app/shared/user/user";
import { Config } from '../../config';
import * as http from 'tns-core-modules/http';
import { Router } from "@angular/router";
import { UserSessionService } from "~/app/shared/user/user-session.service";
registerElement('CardView', () => CardView);
const firebase = require("nativescript-plugin-firebase");

@Component({
    moduleId: module.id,
    selector: "ns-login",
    templateUrl: "login.component.html"
})
export class LoginComponent implements OnInit {

    public user: User;
    loginUrl = Config.apiUrl + '/users/';

    public constructor(private _router: Router, private _sessionService: UserSessionService) {
        this.user = new User();
    }

    public ngOnInit() {
    }

    public login() {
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
                                    this._router.navigate(['/store-registry']);
                                } else {
                                    DialogUtils.showErrorDialog("Error", 'No se pudo autenticar el usuario.');
                                }
                            },
                            (err) => {
                                console.log('Error getting user info: ' + err);
                                DialogUtils.showAlertDialog("Informacion", 'El servicio no está disponible. Inténtelo más tarde');
                            });
                    },
                        function (errorMessage) {
                            console.log("Auth result retrieval error: " + errorMessage);
                        }
                    );
                })
                .catch(error => DialogUtils.showErrorDialog("Error", "Usuario incorrecto"),
                    this.user.password = "");
        } else {
            DialogUtils.showErrorDialog("Error", "Debe ingresar todos los campos");
        }
    }

    createUserSession(user: User) {
        this._sessionService.createSession(user);
    }

}