We provide some simplest examples to start with. Usual runs of BayesForest are
long. So these examples show the conceptual functionality.

#### The major syntax

- `BayesForest` is the main function of the Toolbox
- `BayesForest(input)` takes the input configuration file `input` (string)
- the input configuration file has the following syntax pattern:
  * `#` starts comments at the beginning of a line, whole line is a comment
  * one statement per line, usually in the form `var = value`

For example at the Matlab prompt:

```matlab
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

### Example 1

In this primitive example, we will load 

