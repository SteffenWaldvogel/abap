CLASS zku_cl_abap_basics_main DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zku_cl_abap_basics_main IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*    out->write( 'elo' ).

    DATA lv_string TYPE string.

    lv_string = 'String'.

*    out->write( lv_string ).

    DATA lv_date TYPE d.

    lv_date = '20251009'.

*    out->write( lv_date ).

    DATA lv_time TYPE t.

    lv_time = '123456'.

*    out->write( lv_time ).

    DATA lv_integer TYPE i.

    lv_integer = 999.

    out->write( lv_integer ).

    DATA lv_float TYPE f.

    lv_float = '9.9'.

    DATA lv_char TYPE c.

    lv_char = '1234'.
********* arithmetik
    DATA: lv_num1, lv_num2, lv_result TYPE i.
    lv_num1 = 2.
    lv_num2 = 3.
    lv_result = lv_num1 + lv_num2.

    out->write( lv_result ).

********* IF Zeugs
    IF lv_result = 0.
*      out->write( 'Ja is 0' ).
    ELSE.
*      out->write( 'nein is nich 0' ).
    ENDIF.
********* CASE

    DATA lv_string1 TYPE string.

    lv_string1 = 'DHBW'.
    CASE lv_string1.
      WHEN 'Hello World!'.
*        out->write( 'nüt' ).
      WHEN 'DHBW'.
*        out->write( 'DHBW' ).
      WHEN OTHERS.
*        out->write( 'unbekannt' ).
    ENDCASE.

    DATA lv_testnumb1 TYPE i.
    lv_testnumb1 = 1.

    DO.
      IF lv_testnumb1 NOT BETWEEN 0 AND 10.
        EXIT.
      ENDIF.
*      out->write( lv_testnumb1 ).
      ADD 1 TO lv_testnumb1.
    ENDDO.

    lv_testnumb1 = 1.
    WHILE lv_testnumb1 < 10.
      ADD 2 TO lv_testnumb1.
*      out->write( lv_testnumb1 ).
    ENDWHILE.

* TABELLEN
    TYPES: BEGIN OF ts_meinstrukturtyp,
             carid           TYPE string,
             manufacturer    TYPE string,
             model           TYPE string,
             fuelconsumption TYPE p DECIMALS 2 LENGTH 2,
             price           TYPE i,
           END OF ts_meinstrukturtyp.

    DATA ls_meinstruktur TYPE ts_meinstrukturtyp.

    ls_meinstruktur-carid = '001'.
    ls_meinstruktur-manufacturer = 'Audi'.
    ls_meinstruktur-model = 'A4'.
    ls_meinstruktur-fuelconsumption = '7.55'.
    ls_meinstruktur-price = 50000.

    out->write( ls_meinstruktur ).

* interne Tabelle
    TYPES: tt_cars TYPE STANDARD TABLE OF ts_meinstrukturtyp WITH KEY carid.
    DATA lt_car TYPE tt_cars.

    DATA ls_car1 LIKE LINE OF lt_car.
    DATA ls_car2 LIKE LINE OF lt_car.
    DATA ls_car3 LIKE LINE OF lt_car.

    ls_car1-carid = '001'.
    ls_car1-manufacturer = 'Audi'.
    ls_car1-model = 'A4'.
    ls_car1-fuelconsumption = '7.55'.
    ls_car1-price = 50000.

    ls_car2-carid = '002'.
    ls_car2-manufacturer = 'VW'.
    ls_car2-model = 'Teddy'.
    ls_car2-fuelconsumption = '5.00'.
    ls_car2-price = 12000.

    ls_car3-carid = '003'.
    ls_car3-manufacturer = 'BMW'.
    ls_car3-model = 'M3'.
    ls_car3-fuelconsumption = '9.99'.
    ls_car3-price = 74000.

    INSERT ls_car1 INTO TABLE lt_car.
    INSERT ls_car2 INTO TABLE lt_car.
    INSERT ls_car3 INTO TABLE lt_car.

    out->write( lt_car ).

    DATA lo_car1 TYPE REF TO zku_cl_car.
    CREATE OBJECT lo_car1.

    DATA lo_car2 LIKE lo_car1.
    CREATE OBJECT lo_car2.

    lo_car1->set_type(  iv_marke = 'BMW' iv_model = '330 i' ).
    lo_car1->set_productiondate(  iv_productiondate = '20190922' ).
    lo_car1->set_horsepower( iv_horsepower = 252 ).
    lo_car1->set_price( iv_price = 40000 ).

    lo_car2->set_type( iv_marke = 'Mercedes' iv_model = 'CAMG' ).
    lo_car1->set_productiondate(  iv_productiondate = '20170504' ).
    lo_car1->set_horsepower( iv_horsepower = 367 ).
    lo_car1->set_price( iv_price = 55000 ).

*    out->write( lo_car1->display_attributes(  ) ).
*    out->write( lo_car2->display_attributes(  ) ).

    DATA lt_cars TYPE TABLE OF REF TO zku_cl_car.

    Append lo_car1 to lt_cars.
    Append lo_car2 to lt_cars.

    loop at lt_cars into data(ls_cars).
    out->write( ls_cars->display_attributes(  ) ).
    ENDLOOP.

    data lo_car3 type ref to z_cl_car_constructor.
    create object lo_car3
        exporting
            iv_marke = 'VW'
            iv_model = 'TDI'
            iv_productiondate = '19902010'
            iv_horsepower = 100
            iv_price = 10000.

            out->write( lo_car3->display_attributes(  ) ).
    data lo_car4 like lo_car3.

    data lo_truck type ref to z_cl_truck.

    create object lo_car4
        exporting
            iv_marke = 'Audi'
            iv_model = 'A4'
            iv_productiondate = '20252012'
            iv_horsepower = 500
            iv_price = 120000.

     create object lo_truck
        exporting
            iv_marke = 'DAF'
            iv_model = 'XF'
            iv_productiondate = '20010501'
            iv_horsepower = 300
            iv_price = 80000.

     out->write(  lo_car4->z_if_vehicle~play_sound(  ) ).
     out->write(  lo_truck->z_if_vehicle~play_sound(  ) ).


  ENDMETHOD.
ENDCLASS.
