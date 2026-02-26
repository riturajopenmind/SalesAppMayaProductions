using { mayaproduction as db } from '../db/data-model';

service SalesService {

    // =========================
    // MASTER DATA
    // =========================

    @readonly
    entity Customers as projection on db.Customers;

    @readonly
    entity Products as projection on db.Products;


    // =========================
    // SALES TRANSACTION
    // =========================

    @odata.draft.enabled
    entity SalesOrders as projection on db.SalesOrders {
        *,
        Items
    };

    entity SalesOrderItems as projection on db.SalesOrderItems;


    // =========================
    // ACTIONS
    // =========================

    action confirmOrder(orderID : UUID) returns Boolean;
    action cancelOrder(orderID : UUID) returns Boolean;

}