(module
  (func $severity2index (export "severity2index") (param $sev i32)(result i32)
    ;;  0: unspecified -> 0
    ;;  1: trace       -> 0
    ;;  5: debug       -> 0
    ;;  9: info        -> 0
    ;; 13: warn        -> 1
    ;; 17: error       -> 2
    ;; 21: fatal       -> 3

    (local $masked i32)
    (local $valid i32)

    ;; get only 0-31
    local.get $sev
    i32.const 0x1f
    i32.and
    local.set $masked

    ;; LUT to validate the input
    ;;               FTL  ERR  WRN
    ;;               2    1    1 
    ;;               1    7    3 
    ;;   vuts_rqpo_nmlk_jihg_fedc_ba98_7654_3210
    ;; 0b0000_0000_0010_0010_0010_0000_0000_0000
    ;; 0x   0    0    2    2    2    0    0    0
    i32.const 0x0022_2000
    local.get $masked
    i32.shr_u
    i32.const 1
    i32.and
    local.set $valid

    ;; 13->1, 17->2, 21->3
    local.get $masked
    i32.const 9
    i32.sub
    i32.const 2
    i32.shr_u

    local.get $valid
    i32.mul
  )

  (func $severity2emoji (export "severity2emoji") (param $sev i32)(result i32)
    ;;  0: unspecified -> 0 -> 0x0000_0000
    ;;  1: trace       -> 0 -> 0x0000_0000
    ;;  5: debug       -> 0 -> 0x0000_0000
    ;;  9: info        -> 0 -> 0x0000_0000
    ;; 13: warn        -> 1 -> 0x00e2_9aa0
    ;; 17: error       -> 2 -> 0x00e2_9c96
    ;; 21: fatal       -> 3 -> 0x00e2_98a0

    (local $index i32)
    (local $valid i32)

    ;; get the index for the severity
    local.get $sev
    call $severity2index
    local.set $index

    ;; 0 -> invalid
    local.get $index
    i32.const 0
    i32.ne
    local.set $valid

    ;; LUT for the utf-8(without the common prefix e2)
    i64.const 0x98a0_9c96_9aa0_0000

    ;; shift amount for the LUT
    local.get $index
    i32.const 4
    i32.shl
    i64.extend_i32_u

    ;; 16-bits got
    i64.shr_u
    i32.wrap_i64
    i32.const 0xffff
    i32.and

    i32.const 0x00e2_0000
    i32.or

    local.get $valid
    i32.mul
  )
)
