v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 100 -120 100 -80 {lab=VDD}
N 60 -50 60 90 {lab=A}
N 20 20 60 20 {lab=A}
N 100 -20 100 60 {lab=Q}
N 100 120 100 160 {lab=VSS}
N 100 20 180 20 {lab=Q}
N 100 -50 200 -50 {lab=VDD}
N 200 -100 200 -50 {lab=VDD}
N 100 -100 200 -100 {lab=VDD}
N 100 90 200 90 {lab=VSS}
N 200 90 200 140 {lab=VSS}
N 100 140 200 140 {lab=VSS}
C {gf180mcu_fd_pr/pfet_03v3.sym} 80 -50 0 0 {name=M1
L=0.30u
W=5.40u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 80 90 0 0 {name=M2
L=0.30u
W=1.80u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {ipin.sym} 20 20 0 0 {name=p1 lab=A}
C {opin.sym} 180 20 0 0 {name=p2 lab=Q}
C {iopin.sym} 100 -120 0 0 {name=p3 lab=VDD}
C {iopin.sym} 100 160 0 0 {name=p4 lab=VSS}
