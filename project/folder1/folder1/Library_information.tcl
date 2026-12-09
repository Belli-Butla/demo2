#########################  Library Information ####################
#
##########################  .Lib or Liberty or Logical lib or Timing lib ######################### 
	# 1. Heading 
	# 2. technology("cmos or finfet")
	# 3. unit
	# 4. Operating voltage, process, temperature
	# 5. WLM wire load model
	#  		cap per unit length
	#  		resistance
	#  		area
	#  		net length based on fanout
	# 6. cell information
	# 	name
	# 	footprint
	# 	area
	# 	leakage power
	# 	input pin
	# 		pin direction
	# 		pin capacitance
	# 		max trans time of the pin
	# 		internal power
	# 			rise and fall power
	#

	# 	output pin
	# 		function
	# 		max cap
	# 		max trans	# 		internal power
	# 			internal power based on input tran and output load
	#
	# 	timing
	# 		timing sense -> positive unateness, negative unateness, non-unateness
	# 		cell rise time
	# 		output rise transition
	# 		cell fall time
	# 		output fall transition time 
	#
	# 7. setup and hold times
	# 8. min pulse width
	
#why pvt is considered in logical lib only why not in lef file
	

	######################### #lef file info ######################### 
#
# default height of std cell in 48nm = 1.672
# width = 0.152
# site unit = name -> the tile width and height has 'unit'
# 1. cell name
# class -> core
# origin -> 0 0
# semmetry ->X Y R90
# size -> width by height
# site defination -> unit
#	7. pin info
#
#	PIN Y
    DIRECTION --> OUTPUT ;
    USE --> SIGNAL ;
    PORT
      LAYER --> M1 ;
        RECT 1.1310 0.5530 1.2710 0.6630 ; --> cordinates for y pin from origin
        RECT 0.7350 0.1300 0.7850 0.5030 ;
        RECT 0.7350 0.5030 1.1810 0.5530 ;
        RECT 1.0390 0.1300 1.0890 0.5030 ;
        RECT 1.0390 0.7530 1.0890 1.5440 ;
        RECT 0.7350 0.7530 0.7850 1.5440 ;
        RECT 0.7350 0.7030 1.1810 0.7530 ;
        RECT 1.1310 0.6630 1.1810 0.7030 ;

#
# 	
#LAYER CO ;
        RECT 0.7390 0.2420 0.7810 0.2840 : -> co ordinates of contact cuts 
        RECT 0.7390 1.2980 0.7810 1.3400 ;
        RECT 0.7390 0.1500 0.7810 0.1920 ;
        RECT 0.7390 0.4260 0.7810 0.4680 ;
        RECT 0.7390 0.3340 0.7810 0.3760 ;
        RECT 0.7390 0.1500 0.7810 0.1920 ;
        RECT 0.7390 1.3900 0.7810 1.4320 ;
   # on input pin --> antenna gate area
   # on output pin --> antenna diffusion area
   # ratio = gate area/metal area   -->  used to calculate the resistance (given by foundry)
   #
   	# output pin
   	# 	direction
   	# 	use
   	# 	meatal layer
   	# 	pin co ordinates
   	# 	contact cut co ordinates
   	# 	antenna diffusion area

	#input pin
	#	dir
	#	use
	#	metal layer
	#	pin co - ordinates
	#	ontact cut co ordinates
	#	ANTENNA GATE AREA 0.024 

# 8. OBS --> where to restrict the metal layer routing or diffusion layer formation
	

	######################### .tf file ##########################
	#
	# 1. units
	# 2. color
	# 3. stipple --> patterns on metal for differentiating different layer
	# 4. tile --> default width and height 
	# 5. Metal Layer info (differs for each metal layer)
	# 	mask name
	# 	pitch
	# 	color
	# 	pattern
	# 	min width
	# 	max width
	#	default width
	#	min spacing
	# 	same net spacing
	# 	fat table parallel spacing  --> based on width and parallel length of metal layer
	# 	min area
	# 	min enclosed area
	#
	# 6. Via Info
	#	mask name
	# 	pitch
	# 	color
	# 	pattern
	# 	min width
	# 	max width
	#	default width
	#	min spacing between vias
	#	min cut table
	#	types of cuts
	#
	# 	fat tbl fat contact min cuts -> based
	# 	multiple cuts --> reduce the resistance
	# 	multiple vais --> increase more yield
	#
	# 7. Contact Cut Info
	# 	via layer
	# 	lower layer
	# 	upper layer
	# 	cut wideth
	# 	cut height
	# 	min cut spacing
	# 	enclosed width and height of lower layer
	# 	enclosed width and height of upper layer

	#
	# 8. Metal density for DFM
	# 	if the tile is not filled w r t density rules then , we will do metsl filling 
	# 	current density will help in the electro migration
	# 	
	#	layer				
	#	windowSize			
	#	minDensity			
	#	maxDensity

project name : ORCA_top
- total no cells =  52047 including macros
- total no of macros [IPs or Blocks] = 40
- total no of metal layers = 10 [M1 to M9 and MRDL]
- it is a multi voltage design (always on domains)
- technology node = 28nm
- it is multi clock domain design
- frequency of design = apprx 433 MHz
- it is a block level design
- 

1st step -  import the design
	NDM --> .lib + .lef + .tf + .tlup
hvt.NDM  ---
lvt.NDM     |
rvt.NDM     | ---> new.lib---> we will work in this lib only 
Tech.NDM    |
SRAM.NDM  ---
