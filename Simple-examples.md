We provide some simplest examples to start with. Usual runs of BayesForest are
long. So these examples show the conceptual functionality.

#### The major syntax

- `BayesForest` is the main function of the Toolbox
- `BayesForest(input)` takes the input configuration file `input` (string)
- the input configuration file has the following syntax pattern:
  * `#` starts comments at the beginning of a line, whole line is a comment
  * one statement per line, usually in the form `var = value`

For example at the Matlab prompt:

```Matlab
BayesForest('input-test.txt')
```
and in the _input-test.txt_ file:
```bash
# This is a comment
# The simple example is served to demonstrate the capabilities of the Toolbox and is
# really fast compared to any real example which involves simulation of the real
# tree model.
# Target directory, the statement processed by the BayesForest
target_dir = ./
```
#### Designations
_w_ &mdash; topological order, starting with 0 for the trunk.

_B_<sup><em>w</em></sup> &mdash; branch features of the topological order _w_.

_S_<sup><em>w</em></sup> &mdash; segment features of the topological order _w_.

## Example 1

In this primitive example, we will load the QSM data sets _B_<sup>2</sup> and
_S_<sup>1</sup> for [Espoo maple
QSM](https://github.com/inuritdino/BayesForest/wiki/Data-samples#espoo-maple). Then, we
will try to adjust/optimize parameters of the "SSM", which is a surrogate fake model,
producing no morphological structure and modeling no real tree growth. This phony SSM
just generates random data for _B_<sup>2</sup> and _S_<sup>1</sup>.

The phony SSM takes 6 parameters: first two determining number of samples in each
data set (i.e. _S_<sup>1</sup> and _B_<sup>2</sup>); the other four are mean and
standard deviation for Gaussian noise data for two data sets.

The function that generates the phony data sets to be compared with the real Espoo
tree scatters is essentially a one-liner ([function file](tutorials/ex1/fake_ssm.m)):
```Matlab
function Scatter = fake_ssm(x)

Scatter = {x(3) + x(4)*randn(5,x(1)), x(5) + x(6)*randn(4,x(2))};

end
```

#####

To run BayesForest with this simplest example one needs only to type at the Matlab
prompt:
```Matlab
BayesForest('input-test.txt')
```

