CLASS z_cl_car_constructor DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS display_attributes RETURNING VALUE(attributes) TYPE string.

    METHODS constructor IMPORTING iv_marke          TYPE string
                                  iv_model          TYPE string
                                  iv_productiondate TYPE d
                                  iv_horsepower     TYPE i
                                  iv_price          TYPE i.

interfaces z_if_vehicle.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA mv_marke TYPE string.
    DATA mv_model TYPE string.
    DATA mv_productiondate TYPE d.
    DATA mv_horsepower TYPE i.
    DATA mv_price TYPE i.
ENDCLASS.



CLASS z_cl_car_constructor IMPLEMENTATION.

  METHOD constructor.
    mv_marke = iv_marke.
    mv_model = iv_model.
    mv_productiondate = iv_productiondate.
    mv_horsepower = iv_horsepower.
    mv_price = iv_price.
  ENDMETHOD.

  METHOD display_attributes.
    attributes = |{ 'Marke:' } { mv_marke } { 'Model:' } { mv_model } { 'Production Date:' } { mv_productiondate } { 'Horsepower:' } { mv_horsepower } { 'Price' } { mv_price }|.
  ENDMETHOD.

    method z_if_vehicle~play_sound.
    rv_result = 'car sound'.
    endmethod.

ENDCLASS.
