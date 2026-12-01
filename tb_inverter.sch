v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -200 -20 -150 -20 {lab=A}
N 150 -20 200 -20 {lab=VDD}
N 150 0 260 0 {lab=Q}
N 150 20 200 20 {lab=VSS}
N 260 0 260 30 {lab=Q}
N 260 90 260 110 {lab=0}
N -760 30 -760 10 {lab=VDD}
N -760 90 -760 110 {lab=0}
N -560 30 -560 10 {lab=A}
N -560 90 -560 110 {lab=0}
N -260 30 -260 10 {lab=VSS}
N -260 90 -260 110 {lab=0}
C {inverter.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -200 -20 0 0 {name=l1 sig_type=std_logic lab=A}
C {lab_pin.sym} 200 -20 0 1 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 200 20 0 1 {name=l3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 260 0 0 1 {name=l4 sig_type=std_logic lab=Q}
C {capa.sym} 260 60 0 0 {name=Cload
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 260 110 0 0 {name=l5 lab=0}
C {vsource.sym} -760 60 0 0 {name=Vdd value=3.3 savecurrent=false}
C {lab_pin.sym} -760 10 0 0 {name=l6 sig_type=std_logic lab=VDD}
C {gnd.sym} -760 110 0 0 {name=l7 lab=0}
C {vsource.sym} -560 60 0 0 {name=Vin value="pwl 0 0 10n 0 10.1n 3.3 50n 3.3 50.1n 0" savecurrent=false}
C {lab_pin.sym} -560 10 0 0 {name=l8 sig_type=std_logic lab=A}
C {gnd.sym} -560 110 0 0 {name=l9 lab=0}
C {vsource.sym} -260 60 0 0 {name=Vss value=0 savecurrent=false}
C {lab_pin.sym} -260 10 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {gnd.sym} -260 110 0 0 {name=l11 lab=0}
C {code_shown.sym} -780 180 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code_shown.sym} -780 300 0 0 {name=NGSPICE only_toplevel=true
value="
.control
save all
dc vin 0 3.3 0.001
meas dc vsw when v(q)=1.65
plot v(a) v(q)
tran 0.01n 100n
meas tran td_f trig v(a) val=1.65 rise=1 targ v(q) val=1.65 fall=1
meas tran td_r trig v(a) val=1.65 fall=1 targ v(q) val=1.65 rise=1
plot v(a) v(q) xlimit 9.9n 10.4n
.endc
"}
