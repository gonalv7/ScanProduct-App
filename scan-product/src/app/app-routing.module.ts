import { NgModule } from "@angular/core";
import { NativeScriptRouterModule } from "nativescript-angular/router";
import { Routes } from "@angular/router";

import { ItemsComponent } from "./item/items.component";
import { ItemDetailComponent } from "./item/item-detail.component";
import { LoginComponent } from "./pages/login/login.component";
import { StoreRegistryComponent } from "./pages/store-registry/store-registry.component";
import { ScanProductComponent } from "./pages/scan-product/scan-product.component";

const routes: Routes = [
    { path: "", redirectTo: "/login", pathMatch: "full" },
    { path: "items", component: ItemsComponent },
    { path: "login", component: LoginComponent },
    { path: "item/:id", component: ItemDetailComponent },
    { path: "store-registry", component: StoreRegistryComponent },
    { path: "scan-product", component: ScanProductComponent }
];

@NgModule({
    imports: [NativeScriptRouterModule.forRoot(routes)],
    exports: [NativeScriptRouterModule]
})
export class AppRoutingModule { }
