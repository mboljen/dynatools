# dynastack

Create stacked layers out of surface models along thickness direction.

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

+ [Math::Vector::Real](https://metacpan.org/pod/Math::Vector::Real) - Real vector arithmetic in Perl
+ [Text::Trim](https://metacpan.org/pod/Text::Trim) - Remove leading and/or trailing whitespace from strings

The following software is recommended:

+ [LS-DYNA](https://www.ansys.com/products/structures/ansys-ls-dyna) - General-purpose finite element program
+ [LS-PrePost](https://lsdyna.ansys.com/knowledge-base/ls-prepost) - Advanced pre and post-processor that is delivered with LS-DYNA



## Usage

Drags an arbitrary LS-DYNA shell geometry along the shell normal direction to build a multi-layer pack of stacked components.

### Synopsis

```bash
$ dynastack [--options] <sourcekeyfile>
```

### Options

- **--stack**=_value_
  
  Supply stacking sequence by comma-separated list of items following the syntax *thk*:*nsub*:*type*, where *thk* denotes the physical thickness of the layer, *nsub* the number of shells or solids along the thickness direction, and *type* the element topology, i.e. either `shell` or `solid`.

- **--flip**
  
  Flip the normal vector of all elements of the source layer.  Care should be taken that all source element normals point to the same side of the layer.

- **--offset**=_distance_
  
  Specify offset between first layer and source layer (default: `0`).

- **--bknum**
  
  Enable block numbering.

- **--edgetol**=_num_
  
  Adjust sensitivity to detect edge nodes in terms of fractions of 360 degrees (default: `0.02`).

- **--merge**
  
  Merge adjacent layers by nodal merge (not implemented yet).

- **--invnum**
  
  Reverse numbering.

- **--nid0**=_id_
  
  Offset to node ID (default: `0`)

- **--eid0**=_id_
  
  Offset to element ID (default: `0`)

- **--pid0**=_id_
  
  Offset to part ID (default: `0`)

- **--vid**=_id_
  
  Drag shell elements along LS-DYNA keyfile vector.  Specify ID of vector that is defined in the keyfile.  If no ID is given, each master shell element is dragged along its individual element normal.

- **--contact**
  
  Enable contact definitions between layers using `\*CONTACT` keyword.

- **--cnrb**
  
  Enable stitching of layer edges using `\*CONSTRAINED` keyword.

- **--out**=_value_
  
  Redirect `STDOUT` to external file.

- **--yes**
  
  Overwrite existing files without prompting.


## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

Please make sure to update tests as appropriate.


## License

MIT License

Copyright (c) 2021-2024 Matthias Boljen

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
