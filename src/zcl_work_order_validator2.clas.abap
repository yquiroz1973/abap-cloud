CLASS zcl_work_order_validator2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS:
      validate_create_order IMPORTING iv_work_order_id TYPE n
                                      iv_customer_id   TYPE string
                                      iv_technician_id TYPE string
                                      iv_creation_date TYPE d
                                      iv_status        TYPE string
                                      iv_priority      TYPE string
                            RETURNING VALUE(rv_valid)  TYPE abap_bool,

      validate_update_order IMPORTING iv_work_order_id TYPE n
                                      iv_status        TYPE string
                            RETURNING VALUE(rv_valid)  TYPE abap_bool,

      validate_delete_order IMPORTING iv_work_order_id TYPE n
                                      iv_status        TYPE string
                            RETURNING VALUE(rv_valid)  TYPE abap_bool,

      validate_status_and_priority IMPORTING iv_status       TYPE string
                                             iv_priority     TYPE string
                                   RETURNING VALUE(rv_valid) TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_work_order_validator2 IMPLEMENTATION.
  METHOD validate_create_order.

    " Validar que los campos obligatorios vengan correctos
    IF iv_work_order_id = 0 OR iv_work_order_id IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    IF iv_customer_id = '' OR iv_customer_id IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    IF iv_technician_id = '' OR iv_technician_id IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que el código del cliente corresponda a un cliente existente
    SELECT SINGLE FROM ztb_customer_y
    FIELDS *
    WHERE customer_id = @iv_customer_id
    INTO @DATA(ls_ztb_customer_y).

    IF sy-subrc <> 0.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que el código del técnico corresponda a un técnico existente en la tabla
    SELECT SINGLE FROM ztb_technician_y
    FIELDS *
    WHERE technician_id = @iv_technician_id
    INTO @DATA(ls_ztb_technician_y).

    IF sy-subrc <> 0.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que el campo prioridad tenga valores correspondientes 'A' alta 'B' baja
    IF iv_priority <> 'A' and iv_priority <> 'B'.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que el campo status sea uno de los valores válidos 'PE', 'CO'
    IF iv_status <> 'PE' and iv_status <> 'CO'.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD validate_update_order.
    " Validar que la orden de trabajo exista y tenga el estado pendiente
    SELECT SINGLE FROM ztb_work_order_y
    FIELDS *
    WHERE work_order_id = @iv_work_order_id AND status = @iv_status
    INTO @DATA(ls_ztb_work_order_y).

    IF sy-subrc = 0.
      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD validate_delete_order.
    " Validar que la orden de trabajo exista y tenga el estado pendiente
    SELECT SINGLE FROM ztb_work_order_y
    FIELDS *
    WHERE work_order_id = @iv_work_order_id AND status = @iv_status
    INTO @DATA(ls_ztb_work_order_y).

    IF sy-subrc = 0.
      rv_valid = abap_true.
      RETURN.
    ELSE.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que la orden de trabajo no exista en la tabla ZT_WORK_ORDER_HIST
    SELECT SINGLE FROM ztb_work_order_h
    FIELDS *
    WHERE work_order_id = @iv_work_order_id
    INTO @DATA(ls_ztb_work_order_h).

    IF sy-subrc = 0.
      rv_valid = abap_false.
      RETURN.
    ELSE.
      rv_valid = abap_true.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD validate_status_and_priority.
    " Validar que el campo prioridad tenga valores correspondientes 'A' alta 'B' baja
    IF iv_priority <> 'A' OR iv_priority <> 'B'.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Validar que el campo status sea uno de los valores válidos 'PE', 'CO'
    IF iv_status <> 'PE' OR iv_status <> 'CO'.
      rv_valid = abap_false.
      RETURN.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
