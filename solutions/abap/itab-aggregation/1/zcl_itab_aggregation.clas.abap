CLASS zcl_itab_aggregation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES group TYPE c LENGTH 1.

    TYPES: BEGIN OF initial_numbers_type,
             group  TYPE group,
             number TYPE i,
           END OF initial_numbers_type,
           initial_numbers TYPE STANDARD TABLE OF initial_numbers_type WITH EMPTY KEY.

    TYPES: BEGIN OF aggregated_data_type,
             group   TYPE group,
             count   TYPE i,
             sum     TYPE i,
             min     TYPE i,
             max     TYPE i,
             average TYPE f,
           END OF aggregated_data_type,
           aggregated_data TYPE STANDARD TABLE OF aggregated_data_type WITH EMPTY KEY.

    METHODS perform_aggregation
      IMPORTING
        initial_numbers TYPE initial_numbers
      RETURNING
        VALUE(aggregated_data) TYPE aggregated_data.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_itab_aggregation IMPLEMENTATION.
  METHOD perform_aggregation.
    DATA: ls_in  TYPE initial_numbers_type,
          ls_out TYPE aggregated_data_type.
    FIELD-SYMBOLS: <fs_agg> TYPE aggregated_data_type.

    CLEAR aggregated_data.

    LOOP AT initial_numbers INTO ls_in.
      READ TABLE aggregated_data ASSIGNING <fs_agg> WITH KEY group = ls_in-group.

      IF sy-subrc = 0.
        <fs_agg>-count = <fs_agg>-count + 1.
        <fs_agg>-sum   = <fs_agg>-sum + ls_in-number.

        IF ls_in-number < <fs_agg>-min.
          <fs_agg>-min = ls_in-number.
        ENDIF.

        IF ls_in-number > <fs_agg>-max.
          <fs_agg>-max = ls_in-number.
        ENDIF.

        <fs_agg>-average = <fs_agg>-sum / <fs_agg>-count.
      ELSE.
        CLEAR ls_out.
        ls_out-group   = ls_in-group.
        ls_out-count   = 1.
        ls_out-sum     = ls_in-number.
        ls_out-min     = ls_in-number.
        ls_out-max     = ls_in-number.
        ls_out-average = ls_in-number.
        APPEND ls_out TO aggregated_data.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
