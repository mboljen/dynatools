# dynatools

This collections provides the following tools for processing `LS-DYNA` input and output data:

+ [dynaclean](share/doc/dynaclean.md) - Clean DYNA working directories
+ [dynakeyzip](share/doc/dynakeyzip.md) - Parse `d3hsp` file for included keyfiles
+ [dynaskin](share/doc/dynaskin.md) - Scale 2D objects for forming simulation purposes
+ [dynastack](share/doc/dynastack.md) - Create stacked layers out of surface models along thickness direction
+ [dynatimer](share/doc/dynatimer.md) - Predicts the termination timestamp of running LS-DYNA jobs

## Installation

Use the following command to install this software:

```bash
$ make
$ make install
```

THe default `PREFIX` is set to `/usr/local`.  In order to complete the installation, you need to have write permission to the installation location.

## Requirements

The following software is recommended:

+ [LS-DYNA](https://www.ansys.com/products/structures/ansys-ls-dyna) - General-purpose finite element program
+ [LS-PrePost](https://lsdyna.ansys.com/knowledge-base/ls-prepost) - Advanced pre and post-processor that is delivered with LS-DYNA

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

Please make sure to update tests as appropriate.

## License

[MIT](https://choosealicense.com/licenses/mit/)
