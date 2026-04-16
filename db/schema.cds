namespace my.criticality;

entity Customers {
    key ID : String(10);
    name   : String(100);
    email  : String(100);
    city   : String(50);

    orders : Association to many Orders on orders.customer = $self;
}

entity Products {
    key ID : String(10);
    name   : String(100);
    price  : Decimal(10,2);
    stock  : Integer;

    items  : Association to many OrderItems on items.product = $self;
}

entity Orders {
    key ID : String(10);
    orderNo     : String(20);
    totalAmount : Decimal(10,2);

    customer    : Association to Customers;

    items       : Composition of many OrderItems
                  on items.parent = $self;
}

entity OrderItems {
    key ID : String(10);

    parent  : Association to Orders;
    product : Association to Products;

    quantity : Integer;
    price    : Decimal(10,2);
}