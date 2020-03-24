import { NgModule, NO_ERRORS_SCHEMA } from "@angular/core";
import { NativeScriptModule } from "nativescript-angular/nativescript.module";
import { NativeScriptFormsModule } from "nativescript-angular/forms";
import { TNSFontIconModule } from "nativescript-ngx-fonticon";
import { NativeScriptHttpClientModule } from "nativescript-angular/http-client";

import { AppRoutingModule } from "./app-routing.module";
import { AppComponent } from "./app.component";
import { IfAndroidDirective, IfIosDirective } from './utils/if-platform.directive';
import { ItemsComponent } from "./item/items.component";
import { ItemDetailComponent } from "./item/item-detail.component";
import { ActionBarTitleComponent } from "./components/action-bar/action-bar-title.component";
import { DevicePictureComponent } from "./components/device-picture/device-picture.component";
import { LoginComponent } from "./pages/login/login.component";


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
    ],
    declarations: [
        AppComponent,
        IfAndroidDirective,
        IfIosDirective,
        ItemsComponent,
        ItemDetailComponent,
        ActionBarTitleComponent,
        DevicePictureComponent,
        LoginComponent
    ],
    providers: [],
    schemas: [
        NO_ERRORS_SCHEMA
    ]
})
/*
Pass your application module to the bootstrapModule function located in main.ts to start your app
*/
export class AppModule { }
