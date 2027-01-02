# jieyeo379
Neural Networks

First demonstration of neural networks on textbook example datasets (most likely 
ISLP, ESL, ML for Biomed Apps, in that order)

Focus is on learning to use PyTorch to get the neural network architecture going, 
choosing the appropriate loss function, playing around with the optimiser options 
including learning rate, and loading the data in batches using the DataLoader and 
training the neural network. 

We will be using textbook example datasets, so we do not expect to be doing data 
cleaning or EDA, and the neural network architectures will be those suggested by 
the textbooks, though I hope to randomly try deforming the architectures to see 
how much better or worse things can go, if we get better performance or perhaps 
train faster.

We will start from the simplest feedforward architectures, then convolutional 
neural networks, then recurrent neural networks. Hope to continue to more 
interesting architecures later on.

The basic (fitting/optimisation) part of the theory for neural networks is the 
idea of backpropagation, which I hope to make brief notes for soon. It will take 
much more work to get to the point comparable to generalised linear models, in 
particular linear regression, which is the gold standard, since neural networks, 
like trees, are non-paramtric methods. 

Neural networks work best on unstructured data such as images, audio clips, and 
text (natural language processing), as opposed to tabular data which is better 
handled by trees or generalised linear models. Thus the datasets used in this 
section will be somewhat different from the other sections.