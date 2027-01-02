# jieyeo379
Trees and Forests

First demonstration of trees and ensemble of trees methods on on textbook example 
datasets (most likely ISLP, ESL, ML for Biomed Apps, in that order)

Focus is on learning to use sklearn to fit the trees and forests. Fitting a forest 
is in a way just fitting a whole bunch of trees, and fitting a tree seems like a 
rather mundane brute force business, lacking the coherent statistical theory of 
maximum likelihood estimation underpinning the generalised linear models. But of 
course trees are an unaprameterised statistical model, as opposed to the GLMs, and 
I believe a statistical learning theory is available. Indeed it is probably more 
advanced stuff that I can only hope to get to in the not so near future. 

Closer to the elementary level and immediate practical concerns, is the nature of 
trees to exhibit high variance and overfit. Hence we almost never use a single tree
but rather an ensemble of trees, i.e. a forest. How such forests can be constructed 
(bagging, random forests, various forms of boosting) to help with generalisation 
and to prevent overfitting should be commented upon, and I hope to produce brief 
notes about that soon. It should also include comments on the problem of interpreting 
an ensemble of trees. 

We will be using textbook example datasets, so we do not expect to be doing data 
cleaning or EDA. Since overfitting/generalisation/playing around with hyperparameters 
is the prime concern here (and of course always a concern in all of statistical 
learning), because there are practically no parameters, only hyperparameters, we 
will be doing train-test splits and cross-validation. 