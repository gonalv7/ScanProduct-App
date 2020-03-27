export class Valoration {
    constructor(
        public product_id: string,
        public id: string = "", 
        public excessFat: boolean = false,
        public excessSaturatedFat: boolean = false,
        public excessSodium: boolean = false,
        public excessSugar: boolean = false,
        public onDisplay: boolean = false,
        public onSale: boolean = false,
        public comments: string = ""
    ) {}
}
