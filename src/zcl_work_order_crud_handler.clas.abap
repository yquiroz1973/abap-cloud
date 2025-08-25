CLASS zcl_work_order_crud_handler DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS:
      create_work_order IMPORTING iv_work_order_id TYPE n
                                  iv_customer_id   TYPE string
                                  iv_technician_id TYPE string
                                  iv_creation_date TYPE d
                                  iv_status        TYPE string
                                  iv_priority      TYPE string
                                  iv_description   TYPE string
                        RETURNING VALUE(rv_valid)  TYPE abap_bool,

      read_work_order IMPORTING iv_work_order_id TYPE n
                                iv_status        TYPE string
                      RETURNING VALUE(rv_valid)  TYPE abap_bool,

      update_work_order IMPORTING iv_work_order_id TYPE n
                                  iv_status        TYPE string
                                  iv_priority      TYPE string
                                  iv_description   TYPE string
                        RETURNING VALUE(rv_valid)  TYPE abap_bool,

      delete_work_order IMPORTING iv_work_order_id TYPE n
                        RETURNING VALUE(rv_valid)  TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_work_order_crud_handler IMPLEMENTATION.

  METHOD create_work_order.

    DATA ls_order_work TYPE ztb_work_order_y.

    ls_order_work = VALUE #( work_order_id = iv_work_order_id
                            customer_id = iv_customer_id
                            technician_id = iv_technician_id
                            creation_date = iv_creation_date
                            status = iv_status
                            priority = iv_priority
                            description = iv_description ).

    INSERT INTO ztb_work_order_y VALUES @ls_order_work.

    IF sy-subrc EQ 0.
      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD read_work_order.
    SELECT SINGLE FROM ztb_work_order_y
    FIELDS *
    WHERE work_order_id = @iv_work_order_id
    INTO @DATA(ls_ztb_work_order_y).

    IF sy-subrc = 0.
      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.
  ENDMETHOD.

  METHOD update_work_order.

    DATA ls_order_work TYPE ztb_work_order_y.

    SELECT SINGLE FROM ztb_work_order_y
    FIELDS *
    WHERE work_order_id = @iv_work_order_id
    INTO @ls_order_work.

    IF sy-subrc = 0.

      ls_order_work-status = iv_status.
      ls_order_work-priority = iv_priority.
      ls_order_work-description = iv_description.

      UPDATE ztb_work_order_y FROM @ls_order_work.

      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD delete_work_order.

    DATA ls_order_work TYPE ztb_work_order_y.

    SELECT SINGLE FROM ztb_work_order_y
    FIELDS *
    WHERE work_order_id = @iv_work_order_id
    INTO @ls_order_work.

    IF sy-subrc = 0.

      DELETE ztb_work_order_y FROM @ls_order_work.

      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.


ENDCLASS.
