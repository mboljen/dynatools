# dynatimer

Predicts the estimated termination timestamp of running LS-DYNA job.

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
+ [Statistics::LineFit](https://metacpan.org/pod/Statistics::LineFit) - Least squares line fit, weighted or unweighted

The following software is recommended:

+ [LS-DYNA](https://www.ansys.com/products/structures/ansys-ls-dyna) - General-purpose finite element program

## Usage

Predicts the termination timestamp of running LS-DYNA jobs.

### Synopsis

```bash
$ dynatimer [--options]
```

### Options

- **-C** _path_, **--directory**=_path_
  
  Changes to LS-DYNA simulation folder (default: current directory).

- **-l** _filename_, **--logfile**=_filename_
  
  Changes the filename of the LS-DYNA logfile (default: `d3hsp`).

- **-b** _time_, **--begtim**=_time_
  
  Sets the start time of the LS-DYNA job (default: auto-detect).

- **-e** _time_, **--endtim**=_time_
  
  Sets the termination time of the LS-DYNA job (default: auto-detect).

- **-t** _number_, **--threshold**=_number_
  
  Sets the threshold for admissible R2 (default: `0.92`).

- **-m** _number_, **--max**=_number_
  
  Greps the latest _number_ status messages (default: `10`).

- **-v**, **--verbose**

  Enables verbose output.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

Please make sure to update tests as appropriate.

## License

MIT License

Copyright (c) 2025 Matthias Boljen

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
