//Victoria Lassner

.global _start
_start:
	
	 //f(x)= 5g * 2 - 6g + 8, g = 20
	 
	 //Load values into registers
	 ldr r0,=y 		//pointer
	 ldr r1,=g		//pointer
	 ldr r1, [r1]	//load value of r1 into r1
	 mov r2, #5
	 mov r3, #2
	 mov r4, #6
	 
	 //First term: 5*20*2
	 mul r2, r2, r1
	 mul r2, r2, r3
	 
	 //second term: 6*20
	 mul r4, r4, r1
	 
	 //Subtract first and second term
	 sub r2, r2, r4
	 
	 //mov #8 into r4
	 mov r4,#8
	 //Add third term to previous terms
	 add r2,r2,r4
	 
	 //store into register r1
	 str r2, [r0]
	
	.section       .data
	g: .word 20
	y: .space 4
	
	.end
	
	

	
