export class Product {
    constructor(
        public id: string, 
        public name: string, 
        public barcode: string, 
        public first_file_name: string, 
        public first_file: File,
        public second_file: File,
        public third_file: File
    ) {}
}
