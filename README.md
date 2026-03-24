# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Riley Cowan, Andrew Thompson

## Summary
We learned how to create lasting memory using D latches and used that in conjunction with our multiplexers and demultiplexers from the last lab to create a memory system.

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
Because it will create a loop that the program can not determine if it will end and therefore sends an error.

### What is the meaning of always @(*) in a sensitivity block?
It means that whenever the value of anything changes to run the code within  the always block.

### What importance is memory to digital circuits?
The importance of memory to digital circuits is so that it can make decisions based off of previous results without having to ask for all of that information again.
