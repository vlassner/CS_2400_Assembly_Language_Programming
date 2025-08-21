//Victoria Lassner
.global _start
_start:
	// 1) Define a string (any string) in the variable myStr
	
	//2) Using assembly code, write a sub-procedure StrCount to find the number of words in the string. 
	//Return the word count using register R1.

	//3) In the main function, check if the number of words is an 
	//even number; if even, store integer 1 in variable a variable even, and if it is odd, store 1 in variable odd.
	.data
myStr: .asciz "Hello World!"
even:  .space 4          
odd:   .space 4          

	.text
main:
	// Load the address of myStr into r0
	ldr r0, =myStr
	
	
	bl StrCount
	
	// Check if the word count in r1 is even or odd
	and r1, r1, #1      
	cmp r1, #0          
	beq store_even    //if even

	// If odd
	mov r1, #1          
	ldr r2, =odd        
	str r1, [r2]        
	b stop              

store_even:
	mov r1, #1          
	ldr r2, =even       
	str r1, [r2]                      

StrCount:
	mov r1, #0    //word count
	mov r2, #0    //string index      
	
//count num of words based on number of spaces in phrase
loopstart:
	ldrb r3, [r0, r2]   
	cmp r3, #0          
	beq endloop         

	cmp r3, #' '        
	beq increment_count  

	add r2, r2, #1      
	b loopstart         

increment_count:
	add r1, r1, #1      
	add r2, r2, #1      
	b loopstart         

endloop:
	bx lr               
	
stop:
	.end
