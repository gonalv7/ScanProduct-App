import { Component, OnInit } from "@angular/core";

import { Item } from "./item";
import { ItemService } from "./item.service";
import { Page } from "tns-core-modules/ui/page/page";

@Component({
    selector: "ns-items",
    templateUrl: "./items.component.html"
})
export class ItemsComponent implements OnInit {
    items: Array<Item>;

    constructor(private itemService: ItemService, private _page: Page) { }

    ngOnInit(): void {
        this._page.actionBarHidden = true;
        this.items = this.itemService.getItems();
    }
}
