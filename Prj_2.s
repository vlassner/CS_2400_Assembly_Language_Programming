.global _start
_start:
	
	
	.data
	myArr: .word 2,3,4,5,6,7,8,9,10,11
	check: .space 4
	
	
	.text
	
	//load variables into registers
	ldr r0,=myArr
	mov r1,#0 //iterator
	mov r2, #10 //length of array
	mov r3, #0 //variable for dividing array indices
	mov r4, #0 //move index of array
	mov r5, #2 //lsb number
	mov r6, #0
	ldr r7,=check
	
	
	
	//use loop to iterate through array to divide each element by 2
	loop:
	//end loop once r1 is greater than 10(r2)
	cmp r1,r2
	BGT endloop
	
	ldr r3, [r0, r4]
	asr r3, r3, #1 //divide by 2 using asr
	str r3, [r0,r4]
	
	//Used AND, CMP,ANDEQ
	and r3, r3, r5
	cmp r3, #2
	addeq r6,r6,#1
	add r1,r1,#1
	
	add r4, r4,#4
	B loop
	
	endloop:
	str r6, [r7]
	
	.end

	