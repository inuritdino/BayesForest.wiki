#### "Espoo" maple

Espoo maple was measured in Norway in leaf-off conditions and the system consisted of
a phase-shift based terrestrial laser scanner, namely the Leica HDS6100 with a
650-690 nm wavelength. The distance measurement accuracy and the point separation
angle of the scanner were about 2-3 mm and 0.036 degrees, respectively. The
horizontal distance of the scanner to the trunk was about 7-12 m, giving an average
point density on the surface of the trunk (at the level of the scanner) for a single
scan around 2-5 points per square centimeter. The QSM of the subject maple tree
consists of 19,000 cylinders approximating 3,078 branches.

[[images/qsm/espoo.jpg]]

The data sets for this QSM: [Branching](qsm/espoo/EspooBraData.txt)
(_EspooBraData.txt_) and [Segment](qsm/espoo/EspooSegData.txt) (_EspooSegData.txt_)
features. One can import these features into Matlab using the followingBayesForest
commands:

```matlab
espoo = import_qsm_data('EspooBraData.txt','EspooSegData.txt','tmp.mat');
[bra, seg, qsm_tree] = gen_scatter2('tmp.mat');
```

The first command returns a `tree` object `espoo` (similarly, the second command
returns the same object as `qsm_tree`), which can be drawn as:
```matlab
figure;
espoo.draw;
```

Additionally, `import_qsm_data()` creates the file `tmp.mat` in the current
directory, which is subsequently processed by `gen_scatter2()` to return Matlab
objects containing scatters of this QSM, i.e. `bra` and `seg`. The file `tmp.mat` can
be deleted later by `delete('tmp.mat');` or by any other means.
