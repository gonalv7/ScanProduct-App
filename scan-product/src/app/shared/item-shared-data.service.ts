import { Injectable} from '@angular/core';

@Injectable()
export class ItemSharedDataService {
    item: any;

    getItem() {
        return this.item;
    }

    setItem(item: any) {
        this.item = item;
    }
}
