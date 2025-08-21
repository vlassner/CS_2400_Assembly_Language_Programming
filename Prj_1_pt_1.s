//Victoria Lassner
.global _start
_start:

	mov r0,#4
	mov r1,#8
	mov r2,#255 
	mov r3,#127
	
	//negative flag
	subs r4, r0,r1
	
	//zero flag
	subs r5, r0, r0
	
	//overflow flag - exceed 127
	adds r6, r0, r2
	
	//carry flag - exceed 255
	adds r7, r3,r1
	
	
	.end
