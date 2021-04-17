export class Valoration {
    constructor(
        public product_id: string,
        public id: string = "", 
        public excess_fat: boolean = false,
        public excess_saturated_fat: boolean = false,
        public excess_sodium: boolean = false,
        public excess_sugar: boolean = false,
        public on_display: boolean = false,
        public on_sale: boolean = false,
        public comments: string = "",
        public establishment_id: string = ""
    ) {}
}
