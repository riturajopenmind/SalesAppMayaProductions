namespace mayaproduction;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity Customers : cuid, managed {
    customerUUID : UUID;
    customerId   : Integer64;
    customerName : String(100);
    customerCode : String(100);
    mobile       : String(15);
    custEmail    : String;
    address      : String(255);
    gstNumber    : String(20);
}

entity Products : cuid, managed {
    productUUID: UUID;
    productId : Integer64;
    name     : String(100);
    category : String(50); // Dona, Pattal, RawMaterial
    price    : Decimal(15, 2);
    stock    : Integer;
}

entity SalesOrders : cuid, managed {
    customer    : Association to Customers;
    orderDate   : Date;
    totalAmount : Decimal(15, 2);
    status      : String(30); // New, Confirmed, Delivered
    Items       : Composition of many SalesOrderItems
                      on Items.parent = $self;
}

entity SalesOrderItems : cuid {
    parent     : Association to SalesOrders;
    product    : Association to Products;
    quantity   : Integer;
    price      : Decimal(15, 2);
    itemAmount : Decimal(15, 2);
}
