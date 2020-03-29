import { NgModule } from "@angular/core";
import { NativeScriptRouterModule } from "nativescript-angular/router";
import { Routes } from "@angular/router";
import { LoginComponent } from "./pages/login/login.component";
import { StoreRegistryComponent } from "./pages/store-registry/store-registry.component";
import { ScanProductComponent } from "./pages/scan-product/scan-product.component";
import { RegisterProductComponent } from "./pages/register-product/register-product.component";
import { ValorateProductComponent } from "./pages/valorate-product/valorate-product.component";

const routes: Routes = [
    { path: "", redirectTo: "/login", pathMatch: "full" },
    { path: "login", component: LoginComponent },
    { path: "store-registry", component: StoreRegistryComponent },
    { path: "scan-product", component: ScanProductComponent },
    { path: "register-product", component: RegisterProductComponent },
    { path: "valorate-product", component: ValorateProductComponent }
];

@NgModule({
    imports: [NativeScriptRouterModule.forRoot(routes)],
    exports: [NativeScriptRouterModule]
})
export class AppRoutingModule { }
