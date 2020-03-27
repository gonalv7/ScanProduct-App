export class Product {
    constructor(
        public barcode: string,
        public id: string = "", 
        public name: string = "",
        public first_file_name: string = "", 
        public first_file: File = null,
        public second_file: File = null,
        public third_file: File = null
    ) {}
}
