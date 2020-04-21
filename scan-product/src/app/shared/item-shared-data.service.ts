import { Injectable} from '@angular/core';

@Injectable()
export class ItemSharedDataService {
    item: any;
    item2: any

    getItem() {
        return this.item;
    }

    setItem(item: any) {
        this.item = item;
    }

    getItem2() {
        return this.item2;
    }

    setItem2(item2: any) {
        this.item2 = item2;
    }
}
