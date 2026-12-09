#### inputs for PD

\------------------------x--------------------x----------------

1. netlist
2. SDC  -> for timing constraint
3. logical library(.lib)
4. physical library(.lef)  -- pin info , physical info of std pin
5. technology file (.tf) -- metal layer info
6. tlup file -- its giving the unit parameter , by that we can calculate RC parasitics
7. .upf file -- power check wrt rtl and netlist, where to insert the physical only cell
8. scandef --
9. .def -- (blovk shape and any info from full chip to block level)

&#x09;	(any hard ip or ip pre place info)

.def (port def ==> port placement related info)



fusion compiler -- it is used synthesis to PnR

MMMC - multi mode multi corner

multi mode -  design or testing

multi corner  -





#### PD Terminology

\-------------x------------------x--------------x------------

