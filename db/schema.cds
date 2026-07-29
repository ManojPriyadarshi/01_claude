namespace my.bookshop;

using { cuid, managed, Currency } from '@sap/cds/common';

entity Authors : cuid, managed {
    name    : String(111)  @mandatory;
    books   : Association to many Books on books.author = $self;
}

entity Books : cuid, managed {
    title       : String(111)  @mandatory;
    descr       : String(1111);
    author      : Association to Authors @mandatory;
    genre       : Association to Genres;
    stock       : Integer default 0;
    price       : Decimal(9,2);
    currency    : Currency;
}

entity Genres : cuid {
    name        : String(111);
    parent      : Association to Genres;
    children    : Association to many Genres on children.parent = $self;
}
