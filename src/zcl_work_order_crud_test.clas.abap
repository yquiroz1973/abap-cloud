CLASS zcl_work_order_crud_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS:
      test_create_work_order IMPORTING iv_work_order_id TYPE n
                                       iv_customer_id   TYPE string
                                       iv_technician_id TYPE string
                                       iv_creation_date TYPE d
                                       iv_status        TYPE string
                                       iv_priority      TYPE string
                                       iv_description   TYPE string
                             RETURNING VALUE(rv_valid)  TYPE abap_bool,

      test_read_work_order IMPORTING iv_work_order_id TYPE n
                                     iv_status        TYPE string
                           RETURNING VALUE(rv_valid)  TYPE abap_bool,

      test_update_work_order IMPORTING iv_work_order_id TYPE n
                                       iv_status        TYPE string
                                       iv_priority      TYPE string
                                       iv_description   TYPE string
                             RETURNING VALUE(rv_valid)  TYPE abap_bool,

      test_delete_work_order IMPORTING iv_work_order_id TYPE n
                                       iv_status        TYPE string
                             RETURNING VALUE(rv_valid)  TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_work_order_crud_test IMPLEMENTATION.
  METHOD test_create_work_order.

    DATA: ref_zcl_work_order_validator2 TYPE REF TO zcl_work_order_validator2.
    CREATE OBJECT ref_zcl_work_order_validator2.

    DATA(lv_exists) = ref_zcl_work_order_validator2->validate_create_order( iv_work_order_id = iv_work_order_id
                                                                            iv_customer_id   = iv_customer_id
                                                                            iv_technician_id = iv_technician_id
                                                                            iv_creation_date = iv_creation_date
                                                                            iv_status        = iv_status
                                                                            iv_priority      = iv_priority ).
    IF lv_exists IS NOT INITIAL.
      rv_valid = abap_false.
      RETURN.
    ELSE.

      DATA: re_zcl_work_order_crud_handler TYPE REF TO zcl_work_order_crud_handler.
      CREATE OBJECT re_zcl_work_order_crud_handler.

      re_zcl_work_order_crud_handler->create_work_order(
      iv_work_order_id = iv_work_order_id
      iv_customer_id   = iv_customer_id
      iv_technician_id = iv_technician_id
      iv_creation_date = iv_creation_date
      iv_status        = iv_status
      iv_priority      = iv_priority
      iv_description   = iv_description ).

    ENDIF.

  ENDMETHOD.

  METHOD test_read_work_order.

    DATA:lv_order_id TYPE n,
         lv_status   TYPE string.

    lv_order_id = iv_work_order_id.
    lv_status = iv_status.

    DATA: re_zcl_work_order_crud_handler TYPE REF TO zcl_work_order_crud_handler.
    CREATE OBJECT re_zcl_work_order_crud_handler.

    re_zcl_work_order_crud_handler->read_work_order(
    iv_work_order_id = lv_order_id
    iv_status        = lv_status ).

  ENDMETHOD.

  METHOD test_update_work_order.

    DATA: ref_zcl_work_order_validator2 TYPE REF TO zcl_work_order_validator2.
    CREATE OBJECT ref_zcl_work_order_validator2.

    DATA(lv_exists) = ref_zcl_work_order_validator2->validate_update_order( iv_work_order_id = iv_work_order_id
                                                                            iv_status        = iv_status ).
    IF lv_exists IS NOT INITIAL.
      rv_valid = abap_false.
      RETURN.
    ELSE.

      DATA: re_zcl_work_order_crud_handler TYPE REF TO zcl_work_order_crud_handler.
      CREATE OBJECT re_zcl_work_order_crud_handler.

      re_zcl_work_order_crud_handler->update_work_order(
      iv_work_order_id = iv_work_order_id
      iv_status        = iv_status
      iv_priority      = iv_priority
      iv_description   = iv_description ).

    ENDIF.

  ENDMETHOD.

  METHOD test_delete_work_order.

    DATA: ref_zcl_work_order_validator2 TYPE REF TO zcl_work_order_validator2.
    CREATE OBJECT ref_zcl_work_order_validator2.

    DATA(lv_exists) = ref_zcl_work_order_validator2->validate_delete_order( iv_work_order_id = iv_work_order_id
                                                                            iv_status        = iv_status ).
    IF lv_exists IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ELSE.

      DATA: re_zcl_work_order_crud_handler TYPE REF TO zcl_work_order_crud_handler.
      CREATE OBJECT re_zcl_work_order_crud_handler.

      re_zcl_work_order_crud_handler->delete_work_order(
      iv_work_order_id = iv_work_order_id ).

    ENDIF.

  ENDMETHOD.

ENDCLASS.
