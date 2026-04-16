using my.criticality as db from '../db/schema';

service OrderService {

    entity Orders as select from db.Orders {
        ID,
        orderNo,
        totalAmount,
        customer,
        items,

        // 🔴 Criticality (drives color)
        case
            when totalAmount < 1000 then 1
            when totalAmount < 5000 then 2
            else 3
        end as criticality : Integer,

        // Optional text (not for color)
        case
            when totalAmount < 1000 then 'Low'
            when totalAmount < 5000 then 'Medium'
            else 'High'
        end as status : String
    };

    entity Customers  as projection on db.Customers;
    entity Products   as projection on db.Products;
    entity OrderItems as projection on db.OrderItems;

}