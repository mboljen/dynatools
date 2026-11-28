# dynaskin

Scale 2D objects for forming simulation purposes with DYNA.

This utility is part of the bundle `dynatools` documented [here](../../README.md).

## Installation

Use the following command to install this software:

```bash
$ make
$ make install
```

THe default `PREFIX` is set to `/usr/local`.  In order to complete the installation, you need to have write permission to the installation location.

## Requirements

The following Perl modules are mandatory:

+ [File::Slurp](https://metacpan.org/pod/File::Slurp) - Simple and efficient reading/writing/modifying of complete files
+ [Term::ProgressBar](https://metacpan.org/pod/Term::ProgressBar) - Provide a progress meter on a standard terminal

The following software is recommended:

+ [LS-DYNA](https://www.ansys.com/products/structures/ansys-ls-dyna) - General-purpose finite element program
+ [LS-PrePost](https://lsdyna.ansys.com/knowledge-base/ls-prepost) - Advanced pre and post-processor that is delivered with LS-DYNA

## Usage

Scales a 2D hull geometry with respect to a target geometry and applies a boundary condition to translate each node of the scaled geometry back to its original position using LS-DYNA.

### Synopsis

```bash
$ dynaskin [--options] sourcekeyfile <setkeyfile] targetkeyfile
```

### Options

- **-o**, **--outfile**=_value_
  
  Specify the name of the output file.  Output will be directed to `STDOUT` unless defined.

- **-l**, **--lcidf**=_value_
  
  Specify the load curve ID to be referenced by the keyword `*BOUNDARY_PRESCRIBED_FINAL_GEOMETRY` for parameter `LCIDF`.  A warning message will be issued unless defined.

- **-r**, **--radius**=_value_
  
  Specify the radius of the target beams.

- **-s**, **--scale**=_value_
  
  Specify the scaling factor of the 2D hull geometry.  The default is `1`, i.e. the nodes of the hull surface will not be translated anywhere.  Smaller values will decrease the hull surface, larger values will increase the hull surface.

- **--thamax**=_degrees_
  
  Specify the initial cone angle of the search cone in degrees.  The search cone is oriented along the direction of the normal vectors of the elements of the 2D hull geometry.  The default value is `80` degrees.

- **--thastep**=_degrees_
  
  Specify the search cone increment in degrees.  If no target element is found in the search cone, the cone angle is increased by `thastep`.  The default value is `5` degrees.

- **--flip**
  
  Flip normal vectors of the 2D hull geometry.

- **-f**, **--force**
  
  Ignore existing `setkeyfile`.

- **--dump**
  
  Save the result of the nearest neighbour search to `setkeyfile`.  Existing files will be overwritten.

- **-y**, **--yes**
  
  Overwrite existing files without prompting.


## See also

+ Klein et al.: *How to Combine 3D Textile Modeling with Latest FE Human Body Models*,
  Advances in Transdisciplinary Engineering, Vol. 11, pp. 166-177, [DOI:10.3233/ATDE200022](https://doi.org/10.3233/ATDE200022)


## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

Please make sure to update tests as appropriate.


## License

MIT License

Copyright (c) 2021-2024 Matthias Boljen

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

