export class Product {
    constructor(
        public barcode: string,
        public id: string = "", 
        public name: string = "",
        public main_photo: File = null, 
        public second_photo: File = null,
        public third_photo: File = null,
        public main_photo_url: string = "null",
    ) {}
}
