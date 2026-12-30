; ONI Logic Lab  |  Board 97  |  RAM $0200-$021C
; Reconstructed from the C160 demo. X counts ten cells, five per row.
.org $0200
    STA $02B0        ; Clear display layers. Any byte triggers the command.
    LDX #$00
loop:
    LDA message,X
    STA $02A0,X
    INX
    CPX #$0A
    BNE loop
done:
    JMP done         ; Keep the display intact. Switch RUN off to park.
message:
    .byte $48,$45,$4C,$4C,$4F
    .byte $57,$4F,$52,$4C,$44
