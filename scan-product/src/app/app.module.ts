import { NgModule, NO_ERRORS_SCHEMA } from "@angular/core";
import { NativeScriptModule } from "nativescript-angular/nativescript.module";
import { NativeScriptFormsModule } from "nativescript-angular/forms";
import { TNSFontIconModule } from "nativescript-ngx-fonticon";
import { NativeScriptHttpClientModule } from "nativescript-angular/http-client";
import { TNSCheckBoxModule } from '@nstudio/nativescript-checkbox/angular';

import { AppRoutingModule } from "./app-routing.module";
import { AppComponent } from "./app.component";
import { IfAndroidDirective, IfIosDirective } from './utils/if-platform.directive';
import { ActionBarContainerComponent } from "./components/action-bar-container/action-bar-container.component";
import { DevicePictureComponent } from "./components/device-picture/device-picture.component";
import { LoginComponent } from "./pages/login/login.component";
import { RegisterStoreComponent } from "./pages/register-store/register-store.component";
import { ScanProductComponent } from "./pages/scan-product/scan-product.component";
import { RegisterProductComponent } from "./pages/register-product/register-product.component";
import { ValorateProductComponent } from "./pages/valorate-product/valorate-product.component";
import { ServiceUtils } from './utils/service-util';
import { UserSessionService } from "./shared/user/user-session.service";
import { StoreService } from "./shared/store/store.service";
import { ItemSharedDataService } from "./shared/item-shared-data.service";


@NgModule({
    bootstrap: [
        AppComponent
    ],
    imports: [
        NativeScriptModule,
        AppRoutingModule,
        NativeScriptFormsModule,
        NativeScriptHttpClientModule,
        TNSFontIconModule.forRoot({
            fa: require("../assets/css/font-awesome.css"),
            mdi: require("../assets/css/material-design-icons.css")
        }),
        TNSCheckBoxModule
    ],
    declarations: [
        AppComponent,
        IfAndroidDirective,
        IfIosDirective,
        LoginComponent,
        RegisterStoreComponent,
        ScanProductComponent,
        ActionBarContainerComponent,
        DevicePictureComponent,
        LoginComponent,
        RegisterProductComponent,
        ValorateProductComponent
    ],
    providers: [
        ServiceUtils,
        UserSessionService,
        StoreService,
        ItemSharedDataService
    ],
    schemas: [
        NO_ERRORS_SCHEMA
    ]
})
/*
Pass your application module to the bootstrapModule function located in main.ts to start your app
*/
export class AppModule { }
