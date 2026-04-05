#GOOD

.MODEL SMALL

.STACK 100H

.DATA

base_mssg db "Base: "
exponent_mssg db "Exponent: "
decimal_to_binary db "Decimal to Binary conversion:$"
decimal_inp db "Input: $"
binary_out db "Binary representation: $"
overflow_text db "Overflow encountered$"
prompt_vector1 db "Enter the i and j components of vector 1 (separated by new line): $"
prompt_vector2 db "Enter the i and j components of vector 2 (separated by new line): $"
result_message db "The resulting vector after addition is: ", 0
resul_i db "i+ $"
resul_j db "j$"
g_t db ?
welcome_msg db "Welcome to My EMU8086 Project!$"
feature_msg db "This program includes the following features:$"
feature1 db " 1. Vector Addition (i,j)$"
feature2 db " 2. Factorial implementation(Till 8 Factorial)$"
feature3 db " 3. Binary to Hexadecimal(15 Bit Binary)$"
feature4 db " 4. Binary to Decimal$"
feature5 db " 5. Decimal to Binary$"
feature6 db " 6. Decimal to Hexadecimal$"
feature7 db " 7. Hexadecimal to Binary$"
feature8 db " 8. Hexadecimal to Decimal$"
feature9 db " 9. Power calculation$"
feature10 db "10. Logarithm implementation$"
feature11 db "11. Sine implementation (0 to 180)$"
feature12 db "12. Cosine implementation (0 to 180)$"
feature13 db "13. Tangent implementation (0 to 180)$"
choose_feature db "Choose a feature:$"
tan_undefined db "Undefined Value.$"
fraction_start db "0.$"
comma db ",$"
bin_to_dec_flag dw ?
input dw ?
sin_angles DW 0, 174, 342, 500, 642, 766, 866, 939, 984, 1000, 984, 939, 866, 766, 642, 500, 342, 174, 0
cos_angles DW 1000, 984, 939, 866, 766, 642, 500, 342, 174, 0, 174, 342, 500, 642, 766, 866, 939, 984, 1000
tan_angles DW 0, 176, 363, 577, 839, 1191, 1732, 2747, 5671, 0, 5671, 2747, 1732, 1191, 839, 577, 363, 176, 0
multiplier dw 1,10,100,1000,10000
binary_store_arr dw 32 dup (5)

total dw 0
inp1 dw ?
inp2 dw ?
quotient db ?
;factorial_high_MSB dw ?
factorial_high dw ?
;factorial_low_MSB dw ?
factorial_low dw ?
hexa_inp dw ?






base dw ?
exponent dw ?
power_total_msb dw ?
power_total_lsb dw ?


rest dw ?
sum dw 0
prod dw 1



dividend_msb dw 00000h
dividend_lsb dw ?
divisor dw 09bh
fraction_index dw 0h
fraction_arr dw 3 dup (?)
fraction_counter dw 3h



binary_to_hex_total dw 0h
temp1 dw ? ;last index of array bin
temp2 dw ? ;loop counter
bin_to_hex_exp dw ?

vector1_i dw ?
vector1_j dw ?
vector2_i dw ?
vector2_j dw ?
total_i dw ?
total_j dw ?




.CODE









MAIN PROC


reset_start:

MOV AX,@DATA
MOV DS,AX
m_p:
;call menu_print
call input_func
mov ax, total
cmp ax, 1h
je f1
cmp ax, 2h
je f2
cmp ax, 3h
je f3
cmp ax, 4h
je f4
cmp ax, 5h
je f5
cmp ax, 6h
je f6
cmp ax, 7h
je f7
cmp ax, 8h
je f8
cmp ax, 9h
je f9
cmp ax, 0Bh
je f11
cmp ax, 0Ch
je f12
cmp ax, 0Dh
je f13
;working
f1:
call vector_addition
jmp Exit
;working
f2:
call enter_new_line
call factorial
jmp Exit


f3:
call enter_new_line
call bin_to_hex
jmp Exit

f4:
call enter_new_line
call bin_to_dec
jmp Exit

;working
f5:
call enter_new_line
call dec_to_bin
jmp Exit

f6:
call enter_new_line
call input_func
call enter_new_line
mov ax, total
call dec_to_hex
jmp Exit

f7:
call enter_new_line
mov hexa_inp, 0ABCh
call hex_to_binary
jmp Exit


f8:
call enter_new_line
mov total, 0968Ah
mov ax, total
call hex_to_dec
jmp Exit

f9:
call enter_new_line
call power
call enter_new_line
mov ax, power_total_lsb
call hex_to_dec
jmp Exit

f11:
call enter_new_line
call sin
jmp Exit

f12:
call enter_new_line
call cos
jmp Exit

f13:
call enter_new_line
call tan
jmp Exit

;call dec_to_bin
;call factorial


;call factorial
;call enter_new_line
;mov bx, factorial_low
;mov bx, 014h
;mov hexa_inp, bx
;call hex_to_binary
;hex_to_dec 00000h, 0FFFFh

;call fraction_divide

;call power

;call binary_input
;call enter_new_line
;call bin_arr_print

;call dec_to_hex
;call enter_new_line
;mov ax, binary_to_hex_total
;mov ax, 01415h
;call hex_to_dec
;mov ax, factorial_low
;mov ax, 013h
;call hex_to_dec
;call vector_addition
;call dec_to_hex
;call sin
;call cos
;call tan
;call bin_to_dec
;call bin_to_hex
Exit:
MOV AX,4C00H
INT 21H

MAIN ENDP

;sin_angles

sin proc
    call input_func
    mov ax, total
    mov bl, 0Ah
    div bl
    mov ah, 0h
    lea si, sin_angles
    mov bl, 2h
    mul bl
    add si, ax
    mov ax, [si]
    cmp ax, 1000
    jne other
    call enter_new_line
    mov dl, 31h
    mov ah, 2
    int 21h
    jmp s_r
    other:
    mov dx, 0h
    mov bx, 1000
    call fraction_divide
    s_r:
    ret
sin endp

cos proc
    call input_func
    mov ax, total
    mov bl, 0Ah
    div bl
    mov ah, 0h
    lea si, cos_angles
    mov bl, 2h
    mul bl
    add si, ax
    mov ax, [si]



    mov cx, total
    cmp cx, 90
    jg neg_print

    cmp ax, 1000
    jne other_c
    call enter_new_line
    mov dl, 31h
    mov ah, 2
    int 21h
    jmp c_r
    other_c:
    mov dx, 0h
    mov bx, 1000
    call fraction_divide
    jmp c_r

    neg_print:
    cmp ax, 1000
    jne neg_not_1000
    call enter_new_line
    mov dl, 02Dh
    mov ah,2
    int 21h
    mov dl, 31h
    mov ah,2
    int 21h
    jmp c_r
    neg_not_1000:
    mov ch, 1h
    mov dx, 0h
    mov bx, 1000
    call fraction_divide
    c_r:
    ret
cos endp


tan proc
    call input_func
    mov ax, total
    mov bl, 0Ah
    div bl

    lea si, tan_angles
    mov ah, 0
    mov bl, 2
    mul bl
    add si, ax
    mov ax, [si] ; ax = tan30
    mov bx, 1000
    mov dx, 0h
    div bx
    mov cx, dx
    mov g_t, al

    mov ax, cx
    mov bx, 1000

    mov dx, total
    cmp dx, 180
    je pos
    cmp dx, 90
    je undefined
    jl pos

    mov ch, 1h
    call fraction_divide
    jmp neg_rem

    pos:
    call fraction_divide
    ;jmp pos_rem
    mov dl, 0dh
    mov ah, 2
    int 21h
    mov dl, g_t
    add dl, 30h
    int 21h
    jmp t_r


    neg_rem:
    mov dl, 0dh
    mov ah, 2
    int 21h
    mov dl, 02Dh
    int 21h
    mov dl, g_t
    add dl, 30h
    int 21h
    jmp t_r
    ;mov dl, 0dh
;    mov ah,2
;    int 21h
;    mov dl, g_t
;    add dl, 30h
;    mov ah, 2
;    int 21h
;    lea si, fraction_start1
;    call mssg_show
    undefined:
    call enter_new_line
    lea si, tan_undefined
    call mssg_show
    t_r:
    ret
tan endp

binary_input proc
    mov cx, 32
    mov si, binary_store_arr
    mov bx, 0
    fill:
    mov [si], 5h
    add si, 2
    loop fill

    mov cx, 32
    mov si, binary_store_arr
    mov bx, 0
    b_i_l:
    mov ah, 1
    int 21h
    cmp al, 0dh
    je e
    sub al, 30h
    mov ah, 0
    mov [si], ax
    add si, 2
    loop b_i_l
    e:
    mov dh, cl
    mov cx, 1
    loop b_i_l

    mov ax, 32
    mov cl, dh
    sub ax, cx
    mov temp2, ax
    mov temp1, si
    ret
binary_input endp

bin_arr_print proc
    mov si, binary_store_arr
    b_a_p:
    mov dl, [si]
    cmp dl, 05h
    je b_a_e
    add dl, 30h
    mov ah, 2
    int 21h
    add si, 2
    loop b_a_p
    b_a_e:
    ret
bin_arr_print endp

bin_to_dec proc
    mov ax, bin_to_dec_flag
    inc ax
    mov bin_to_dec_flag, ax
    call bin_to_hex
    mov ax, binary_to_hex_total
    call hex_to_dec
    ret
bin_to_dec endp

bin_to_hex proc
    lea si, binary_store_arr
    mov ax, [si]
    cmp ax, 05h
    jne b_t_d

    call binary_input
    call enter_new_line
    ;binary_to_dec_total
    mov ax, 2h
    mov base, ax
    mov ax, 0h
    mov bin_to_hex_exp, ax
    mov ax, bin_to_hex_exp
    mov exponent, ax

    mov si, 0h
    add si, temp1
    sub si, 2
    mov cx, temp2

    b_t_d:

    call power
    mov bx, power_total_lsb
    mov ax, [si]
    mul bx
    mov bx, binary_to_hex_total
    add bx, ax
    mov binary_to_hex_total, bx
    sub si, 2
    mov bx, bin_to_hex_exp
    inc bx
    mov bin_to_hex_exp, bx
    mov cx, temp2
    mov bx, temp2
    dec bx
    mov temp2, bx
    mov bx, bin_to_hex_exp
    mov exponent, bx
    mov ax, 2h
    mov base, ax
    loop b_t_d

    mov ax, bin_to_dec_flag
    cmp ax, 1h
    je bin_to_hex_r
    mov bx, binary_to_hex_total
    mov total, bx
    call dec_to_hex
    bin_to_hex_r:
    ret
bin_to_hex endp

dec_to_bin proc
     ;bin_array empty
    ;mov cx, 32
;    mov si, binary_store_arr
;    mov bx, 0
;    fill1:
;    mov [si], 5h
;    add si, 2
;    loop fill1
    ; bin_array empty

    ; stack is empty
    mov bx, 0CBh
    push bx
    ; stack is empty
    lea si, decimal_to_binary
    call mssg_show
    call enter_new_line
    lea si, decimal_inp
    call mssg_show
    call input_func
    mov bx, total
    mov inp1, bx
    call enter_new_line
    lea si, binary_out
    call mssg_show


    d_to_b:
    mov ax, inp1
    mov dx, 0h
    mov bx, 02h
    div bx ; rem = ax quot = dx


    cmp ax, 0h
    je t1


    mov inp1, ax
    push dx
    jmp d_to_b


    t1:
    add dx, 030h
    mov ah, 2
    int 21h
    b_print:
    pop dx
    cmp dx, 0CBh
    je r
    add dx, 030h
    mov ah, 2
    int 21h
    jmp b_print

    r:
    ret
dec_to_bin endp






dec_to_hex proc

    ; push a marker (0CBh) to the stack
    inc cx
    mov ax, 0cbh
    push ax

    ; Load the value of 'total' into AX and check if it is zero
    mov ax, total
    cmp ax, 0h

    jne d_t_h_l  ; If AX > 0, jump to decimal-to-hex logic

    ; If total is zero, call input_func and print a new line
    call input_func
    call enter_new_line

    ; Initialize CX to track the number of characters in the result
    mov cx, 0h
    inc cx

    ; Main loop to process the decimal value into hexadecimal
    d_t_h_l:
        mov ax, total        ; Load 'total' into AX
        cmp ax, 0h           ; Check if AX is zero
        je d_t_h_l_e         ; If zero, exit the loop

        mov bx, 010h         ; Set BX to 16 (hexadecimal base)
        mov dx, 0h           ; Clear DX for division
        div bx               ; Divide AX by BX (AX / 16)
        mov total, ax        ; Store the quotient back in 'total'
        cmp ax, 0h           ; Check if the quotient is zero
        je r1                ; If zero, jump to process remainder

        ; Process remainder (DX) into hexadecimal character
        cmp dx, 09h          ; Check if remainder is <= 9
        jg add37h            ; If > 9, jump to add 37h to convert to letter

    single_digit:            ; Clear DH
        add dl, 030h         ; Convert to ASCII digit
        push dx              ; Push the character to the stack
        jmp d_t_h_l          ; Repeat the loop

    add37h:
        inc cx
        add dl, 037h
        mov dh, 0               ; Increment character count
        push dx         ; Convert to ASCII letter (A-F)
        jmp d_t_h_l          ; Repeat the loop

    ; Handle edge cases for specific remainder values
    r1:                  ; Increment character count
        cmp dx, 0Ah          ; Check if remainder is 10
        jl single_digit      ; If < 10, process as a single digit

        cmp dx, 0Fh          ; Check if remainder is 15
        jne not_f            ; If not 15, handle normally
        je f                 ; If 15, handle as 'F'

    f:
        mov dx, 046h         ; Load ASCII 'F' into DX
        push dx              ; Push to the stack
        jmp d_t_h_l          ; Repeat the loop

    not_f:
        add dx, 37h          ; Convert to ASCII
        push dx              ; Push to the stack
        jmp d_t_h_l          ; Repeat the loop

    ; Pop and display characters from the stack
    d_t_h_s:
        pop ax               ; Pop the top value from the stack
        cmp ax, 0cbh         ; Check if it's the marker (0CBh)
        je r2                ; If marker, return
        mov dx, ax           ; Move popped value to DX
        mov ah, 2            ; Set DOS interrupt for output
        int 21h              ; Print the character
        loop d_t_h_s         ; Repeat until the stack is empty

    r2:
        ret                  ; Return from the procedure

    ; Handle end of conversion and cleanup
    d_t_h_l_e:
        pop dx               ; Pop the top value from the stack
        cmp dx, 0CBh         ; Check if it's the marker (0CBh)
        je r2                ; If marker, return
        mov ah, 2            ; Set DOS interrupt for output
        int 21h              ; Print the character
        jmp d_t_h_l_e        ; Repeat until the stack is empty

dec_to_hex endp


hex_to_binary proc
    ; mov input value in hexa_inp then call
    mov bx, 0CBh
    push bx
    mov bx, hexa_inp
    mov inp1, bx
    jmp d_to_b
hex_to_binary endp


hex_to_dec proc
    mov cx, 0h
    mov bx, 0Ah
    mov dx, 0h
    lsb_conversion:
    inc cx
    div bx
    push dx
    mov dx, 0h
    cmp ax, 0h
    je p_hex_to_dec
    jmp lsb_conversion


    p_hex_to_dec:
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    loop p_hex_to_dec

    ret
hex_to_dec endp


vector_addition proc
    call enter_new_line
    lea si, prompt_vector1
    call mssg_show
    call enter_new_line
    call input_func
    mov cx, total
    mov vector1_i, cx
    call enter_new_line
    call input_func
    mov cx, total
    mov vector1_j, cx

    call enter_new_line
    lea si, prompt_vector2
    call mssg_show
    call enter_new_line
    call input_func
    mov cx, total
    mov vector2_i, cx
    call enter_new_line
    call input_func
    mov cx, total
    mov vector2_j, cx


    mov ax, vector1_i
    mov bx, vector2_i
    add ax, bx
    mov total_i, ax

    mov ax, vector1_j
    mov bx, vector2_j
    add ax, bx
    mov total_j, ax

    call enter_new_line
    mov ax, total_i
    call hex_to_dec

    lea si, resul_i
    call mssg_show

    mov ax, total_j
    call hex_to_dec

    lea si, resul_j
    call mssg_show
    ret


vector_addition endp

power proc

    mov bx, base
    cmp bx, 0h
    jg start

    ;lea si, base_mssg
;    call mssg_show
    call input_func
    mov bx, total
    mov base, bx
    call enter_new_line

    ;lea si, exponent_mssg
;    call mssg_show
    call input_func
    mov bx, total
    mov exponent, bx


    start:
    mov ax, 1
    mov bx, base
    mov cx, exponent
    cmp cx, 0
    je power_res1

    pow:
    dec cx
    mul bx

    mov power_total_msb, dx
    mov power_total_lsb, ax
    cmp cx, 0
    je power_res1
    p_loop:
    mov ax, power_total_msb
    mov bx, base
    mul bx
    mov power_total_msb, ax
    mov ax, power_total_lsb
    mul bx
    cmp dx, 0h
    jle p_loop_point
    mov bx, power_total_msb
    add bx, dx
    mov power_total_msb, bx
    mov power_total_lsb,ax
    jmp q1
    p_loop_point:
    mov power_total_lsb,ax
    q1:
    loop p_loop


    ;test dx, dx        ; Check if DX (high part of result) is non-zero (overflow)
;    jnz overflow       ; Jump to overflow if DX ? 0
;    jo overflow
;    loop pow

    pow_res:

    mov ax, 0
    mov exponent, ax
    mov base, ax
    ret

    overflow:
    lea dx, overflow_text
    mov ah, 9
    int 21h
    mov ax, -1                ; Set AX to -1 to indicate overflow
    ret

    power_res1:
    mov power_total_lsb, ax
    mov ax, 0
    mov exponent, ax
    mov base, ax
    ret


power endp


factorial proc

    call input_func
    mov bx, total
    cmp bx, 0h
    je zero_fac
    mov inp1, bx
    mov ax, 1
    mov cx, inp1

    cmp cx, 08h
    jle lower_start

    higher_start_1:
    cmp cx, 08h
    je a
    mul cx
    mov factorial_high, ax
    loop higher_start_1

    a:
    mov ax, 1
    lower_start:
    mul cx
    mov factorial_low, ax
    loop lower_start


    mov ax, factorial_high
    mov bx, factorial_low
    cmp ax, 0h
    je k
    mul bx
    mov factorial_high, dx
    mov factorial_low, ax

    zero_fac:
    call enter_new_line
    mov dl, 31h
    mov ah, 2
    int 21h
    jmp f_r
    k:
    call enter_new_line
    mov ax, factorial_low
    call hex_to_dec
    f_r:
    ret


factorial endp

mssg_show proc
    mov dx, si
    mov ah, 09h
    int 21h
    ret
mssg_show endp

enter_new_line proc
    mov dl, 0dh
    mov ah, 2
    int 21h
    mov dl, 0ah
    int 21h
    ret
enter_new_line endp

input_func proc
    mov bx, 0CBh
    push bx

    mov cx, 5
    inp:
    mov ah, 1
    int 21h
    cmp al, 0dh
    je skip
    sub al, 30h
    mov ah, 0
    push ax

    loop inp

    skip:
    mov si, 0
    mov total, 0


    print:
    pop bx
    cmp bx, 0CBh
    je return
    cmp bx, 0h
    je zero
    mov ax, multiplier[si]
    add si, 2
    mul bx
    mov bx, total
    add bx, ax
    mov total, bx
    jmp print
    zero:
    add si, 2
    jmp print

    return:
    ret
input_func endp


fraction_divide proc
    ;call input_func
;    mov ax, total

    mov dividend_lsb, ax

    ;call enter_new_line

    ;call input_func
;    mov ax, total
    mov divisor, bx ; this was ax.

    call enter_new_line

    cmp ch, 1h
    jne pos_num
    mov dl, 02Dh
    mov ah, 2
    int 21h

    pos_num:
    lea si, fraction_start
    call mssg_show
    ;input line
    fraction_divide_loop:
    mov dx, dividend_msb
    mov ax, dividend_lsb
    mov bx, divisor
    mov cx, 0Ah
    mul cx
    div bx
    ;push ax
    ;new
    lea si, fraction_arr
    add si, fraction_index
    mov [si], ax
    mov cx, fraction_index
    inc cx
    mov fraction_index, cx
    ;new

    mov dividend_lsb, dx
    mov dx, fraction_counter
    dec dx
    cmp dx, 0
    mov fraction_counter, dx
    je fraction_print
    jmp fraction_divide_loop

    mov cx, 0h
    mov fraction_index, cx
    mov cx, 3
    fraction_print:
    ;pop dx

    lea si, fraction_arr
    add si, fraction_counter
    mov dl, [si]
    mov bx, fraction_counter
    inc bx
    mov fraction_counter, bx

    add dx, 30h
    mov ah,2
    int 21h
    loop fraction_print

    ret
fraction_divide endp
menu_print proc
    call enter_new_line
    lea si, welcome_msg
    call mssg_show
    call enter_new_line
    lea si, feature_msg
    call mssg_show
    call enter_new_line
    lea si, feature1
    call mssg_show
    call enter_new_line
    lea si, feature2
    call mssg_show
    call enter_new_line
    lea si, feature3
    call mssg_show
    call enter_new_line
    lea si, feature4
    call mssg_show
    call enter_new_line
    lea si, feature5
    call mssg_show
    call enter_new_line
    lea si, feature6
    call mssg_show
    call enter_new_line
    lea si, feature7
    call mssg_show
    call enter_new_line
    lea si, feature8
    call mssg_show
    call enter_new_line
    lea si, feature9
    call mssg_show
    call enter_new_line
    lea si, feature10
    call mssg_show
    call enter_new_line
    lea si, feature11
    call mssg_show
    call enter_new_line
    lea si, feature12
    call mssg_show
    call enter_new_line
    lea si, feature13
    call mssg_show
    call enter_new_line
    lea si, choose_feature
    call mssg_show
    ret
menu_print endp

END MAIN
