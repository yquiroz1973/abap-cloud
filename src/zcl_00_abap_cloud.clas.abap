CLASS zcl_00_abap_cloud DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_00_abap_cloud IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    DATA ls_order_work TYPE ztb_status.

    ls_order_work = VALUE #( status_code = 'PE'
                            status_description = 'Pending' ).

    INSERT INTO ztb_status VALUES @ls_order_work.

    ls_order_work = VALUE #( status_code = 'CO'
                            status_description = 'Completed' ).

    INSERT INTO ztb_status VALUES @ls_order_work.


    " Ingreso
*    DATA: ref_zcl_work_order_crud_test TYPE REF TO zcl_work_order_crud_test.
*    CREATE OBJECT ref_zcl_work_order_crud_test.
*
*    DATA(lv_exists) = ref_zcl_work_order_crud_test->test_create_work_order( iv_work_order_id = 5
*                                                                            iv_customer_id   = '02'
*                                                                            iv_technician_id = '02'
*                                                                            iv_creation_date = '20250825'
*                                                                            iv_status        = 'PE'
*                                                                            iv_priority      = 'A'
*                                                                            iv_description   = 'ORDEN NUMERO CINCO' ).

    " Actualizar
*    DATA: ref_zcl_work_order_crud_test TYPE REF TO zcl_work_order_crud_test.
*    CREATE OBJECT ref_zcl_work_order_crud_test.
*
*    DATA(lv_exists) = ref_zcl_work_order_crud_test->test_update_work_order( iv_work_order_id = 5
*                                                                            iv_status        = 'CO'
*                                                                            iv_priority      = 'B'
*                                                                            iv_description   = 'ORDEN NUMERO CUATRO ACTUALIZADA' ).

    " Eliminación
*    DATA: ref_zcl_work_order_crud_test TYPE REF TO zcl_work_order_crud_test.
*    CREATE OBJECT ref_zcl_work_order_crud_test.
*
*    DATA(lv_exists) = ref_zcl_work_order_crud_test->test_delete_work_order( iv_work_order_id = 4
*                                                                            iv_status        = 'PE' ).

    " Consulta de registro
*    DATA: ref_zcl_work_order_crud_test TYPE REF TO zcl_work_order_crud_test.
*    CREATE OBJECT ref_zcl_work_order_crud_test.
*
*    ref_zcl_work_order_crud_test->test_read_work_order(
*         iv_work_order_id = 6
*         iv_status        = 'PE' ).
*

  ENDMETHOD.

ENDCLASS.
