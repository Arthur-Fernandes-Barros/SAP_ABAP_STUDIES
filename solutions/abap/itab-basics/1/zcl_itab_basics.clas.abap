CLASS zcl_itab_basics DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES group TYPE c LENGTH 1.
    TYPES: BEGIN OF initial_type,
             group       TYPE group,
             number      TYPE i,
             description TYPE string,
           END OF initial_type,
           itab_data_type TYPE STANDARD TABLE OF initial_type WITH EMPTY KEY.

    METHODS fill_itab
           RETURNING
             VALUE(initial_data) TYPE itab_data_type.

    METHODS add_to_itab
           IMPORTING initial_data TYPE itab_data_type
           RETURNING
             VALUE(updated_data) TYPE itab_data_type.

    METHODS sort_itab
           IMPORTING initial_data TYPE itab_data_type
           RETURNING
             VALUE(updated_data) TYPE itab_data_type.

    METHODS search_itab
           IMPORTING initial_data TYPE itab_data_type
           RETURNING
             VALUE(result_index) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_itab_basics IMPLEMENTATION.

  METHOD fill_itab.
    DATA ls_line TYPE initial_type.

    CLEAR initial_data.

    ls_line-group = 'A'. ls_line-number = 10. ls_line-description = 'Group A-2'. APPEND ls_line TO initial_data.
    ls_line-group = 'B'. ls_line-number = 5.  ls_line-description = 'Group B'.   APPEND ls_line TO initial_data.
    ls_line-group = 'A'. ls_line-number = 6.  ls_line-description = 'Group A-1'. APPEND ls_line TO initial_data.
    ls_line-group = 'C'. ls_line-number = 22. ls_line-description = 'Group C-1'. APPEND ls_line TO initial_data.
    ls_line-group = 'A'. ls_line-number = 13. ls_line-description = 'Group A-3'. APPEND ls_line TO initial_data.
    ls_line-group = 'C'. ls_line-number = 500. ls_line-description = 'Group C-2'. APPEND ls_line TO initial_data.
  ENDMETHOD.


  METHOD add_to_itab.
    DATA ls_line TYPE initial_type.
    updated_data = initial_data.

    ls_line-group = 'A'.
    ls_line-number = 19.
    ls_line-description = 'Group A-4'.
    APPEND ls_line TO updated_data.
  ENDMETHOD.


  METHOD sort_itab.
    updated_data = initial_data.
    SORT updated_data BY group ASCENDING number DESCENDING.
  ENDMETHOD.


  METHOD search_itab.
    DATA lv_index TYPE sy-tabix.
    LOOP AT initial_data ASSIGNING FIELD-SYMBOL(<fs_line>) WHERE number = 6.
      lv_index = sy-tabix.
      EXIT.
    ENDLOOP.

    result_index = lv_index. "retorna o índice encontrado"
  ENDMETHOD.

ENDCLASS.
