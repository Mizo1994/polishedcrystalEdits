MACRO nontrainer_contact
; name, description, trainer class pic
	dw \1, \2
	db \3
ENDM

NonTrainerContactInfo:
; entries correspond to PHONECONTACT_* constants (see constants/trainer_constants.asm)
	table_width NONTRAINER_CONTACT_INFO_SIZE
	nontrainer_contact .none,     .none,          TRAINER_NONE
	nontrainer_contact .mom,      .mom_desc,      MOM_PIC
	nontrainer_contact .bikeshop, .bikeshop_desc, TRAINER_NONE
	nontrainer_contact .bill,     .bill_desc,     BILL_T
	nontrainer_contact .elm,      .elm_desc,      PROF_ELM
	nontrainer_contact .lyra,     .lyra_desc,     LYRA1
	nontrainer_contact .buena,    .buena_desc,    BUENA_PIC
	assert_table_length NUM_NONTRAINER_PHONECONTACTS + 1

; names can be up to 8 characters, and descriptions up to 18
.none:          db "@"
.mom:           db "Mom@"
.mom_desc:      db "Your mom@"
.bikeshop:      db "Bicycles@"
.bikeshop_desc: db "Miracle Cycle@"
.bill:          db "Bill@"
.bill_desc:     db "#maniac@"
.elm:           db "Prof.Elm@"
.elm_desc:      db "#mon Prof.@"
.lyra:          db "Lyra@"
.lyra_desc:     db "<PK><MN> Trainer@"
.buena:         db "Buena@"
.buena_desc:    db "Disc Jockey@"
