# Copyright 2020 Matthias Boljen. All rights reserved.
#
# Created:        Mo 2020-04-06 13:20:52 CEST
# Last Modified:  Tue 2021-10-19 17:10:33 CEST
#
# This program is free software; you can redistribute it and/or
# modify it under the same terms as Perl itself.

package CAE::DYNA::Keyword::Contact_Automatic_Surface_To_Surface;

use Moose;
use namespace::autoclean;

use Data::Dumper;
use CAE::DYNA::Helpers;

extends 'CAE::DYNA::Keyword';

has '+name' => (
    default => '*CONTACT_AUTOMATIC_SURFACE_TO_SURFACE',
);

has '+title_ok' => (
    default => 0,
);

has 'cid'     => ( is => 'rw', isa => 'Maybe[Int]' );
has 'heading' => ( is => 'rw', isa => 'Maybe[Str]' );

# Card 1
has 'ssid'   => ( is => 'rw', isa => 'Int', required => 1 );
has 'msid'   => ( is => 'rw', isa => 'Int', required => 1 );
has 'sstyp'  => ( is => 'rw', isa => 'Int', required => 1 );
has 'mstyp'  => ( is => 'rw', isa => 'Int', required => 1 );
has 'sboxid' => ( is => 'rw', isa => 'Maybe[Int]' );
has 'mboxid' => ( is => 'rw', isa => 'Maybe[Int]' );
has 'spr'    => ( is => 'rw', isa => 'Int', default => 0 );
has 'mpr'    => ( is => 'rw', isa => 'Int', default => 0 );

# Card 2
has 'fs'     => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'fd'     => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'dc'     => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'vc'     => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'vdc'    => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'penchk' => ( is => 'rw', isa => 'Int', default => 0 );
has 'bt'     => ( is => 'rw', isa => 'Num', default => 0.0 );
has 'dt'     => ( is => 'rw', isa => 'Num', default => 1E20 );

# Card 3
has 'sfs'  => ( is => 'rw', isa => 'Num', default => 1.0 );
has 'sfm'  => ( is => 'rw', isa => 'Num', default => 1.0 );
has 'sst'  => ( is => 'rw', isa => 'Maybe[Num]' );
has 'mst'  => ( is => 'rw', isa => 'Maybe[Num]' );
has 'sfst' => ( is => 'rw', isa => 'Num', default => 1.0 );
has 'sfmt' => ( is => 'rw', isa => 'Num', default => 1.0 );
has 'fsf'  => ( is => 'rw', isa => 'Num', default => 1.0 );
has 'vsf'  => ( is => 'rw', isa => 'Num', default => 1.0 );


=head1 NAME

CAE::DYNA::Keyword::Contact_Automatic_Surface_To_Surface - Module for handling keyword

=head1 VERSION

=head1 SYNOPSIS

    use CAE::DYNA::Keyword::Contact_Automatic_Surface_To_Surface;

=head1 DESCRIPTION

=head1 METHODS

=over 4

=cut

#-------------------------------------------------------------------------------
#     U I D
#-------------------------------------------------------------------------------

=item uid

...

=cut

sub uid
{
    my ($self) = @_;
    return $self->cid;
}


#-------------------------------------------------------------------------------
#     R E A D
#-------------------------------------------------------------------------------

=item read

...

=cut

sub read
{
    #
    my ($class, $params) = @_;

    #
    confess "Subroutine 'read' cannot be invoked as a method"
        if defined blessed($class);

    #
    my $host    = $params->{host};
    my $keyword = $params->{keyword};
    my $buffer  = $params->{buffer};

    # Check buffer boundaries
    my ($buffer_min, $buffer_max) = ( 0, scalar @{$buffer} );

    #
    my @result;

    #
    my @card = @{$buffer};

    #
    my ($cid,$heading) =
        ($keyword =~ m/\_ID/i) ?
            CAE::DYNA::Helpers::unpackundef('A10A70', shift @card) : undef;

    # Card 1
    my ($ssid, $msid, $sstyp, $mstyp, $sboxid, $mboxid, $spr, $mpr) =
        CAE::DYNA::Helpers::unpackundef('A10' x 8, $card[0]);

    # Card 2
    my ($fs, $fd, $dc, $vc, $vdc, $penchk, $bt, $dt) =
        CAE::DYNA::Helpers::unpackundef('A10' x 8, $card[1]);

    # Card 3
    my ($sfs, $sfm, $sst, $mst, $sfst, $sfmt, $fsf, $vsf) =
        CAE::DYNA::Helpers::unpackundef('A10' x 8, $card[2]);

    #
    my $new = __PACKAGE__->new({
        name    => $keyword,
        host    => $host,
        ssid    => $ssid,
        msid    => $msid,
        sstyp   => $sstyp,
        mstyp   => $mstyp,
        sboxid  => $sboxid,
        mboxid  => $mboxid,
        spr     => $spr,
        mpr     => $mpr,
        fs      => $fs,
        fd      => $fd,
        dc      => $dc,
        vc      => $vc,
        vdc     => $vdc,
        penchk  => $penchk,
        bt      => $bt,
        dt      => $dt,
        sfs     => $sfs,
        sfm     => $sfm,
        sst     => $sst,
        mst     => $mst,
        sfst    => $sfst,
        sfmt    => $sfmt,
        fsf     => $fsf,
        vsf     => $vsf,
    });

    # Set title
    $new->heading($heading);

    #
    push @result, $new;

    # Return results array
    return @result;
}


#-------------------------------------------------------------------------------
#     S T R I N G I F Y
#-------------------------------------------------------------------------------

=item stringify

Prints the shell set in keyword format.

=cut

sub stringify
{
    #
    my ($self) = @_;

    #
    my $str = $self->name . "\n";

    #
    if (defined $self->heading)
    {
        $str .= sprintf("\$#%8s%-70s\n", qw(cid heading));
        $str .= sprintf("%10s%-70s\n", $self->cid, $self->heading);
    }

    # Card 1
    $str .=
        sprintf("\$#%8s" . ("%10s" x 7) . "\n",
            qw( ssid msid sstyp mstyp sboxid mboxid spr mpr ));

    #
    $str .=
        sprintf(("%10s" x 8) . "\n",
            $self->ssid,
            $self->msid,
            $self->sstyp,
            $self->mstyp,
            defined $self->sboxid ? $self->sboxid : '',
            defined $self->mboxid ? $self->mboxid : '',
            $self->spr,
            $self->mpr,
        );

    # Card 2
    $str .=
        sprintf("\$#%8s" . ("%10s" x 7) . "\n",
            qw( fs fd dc vc vdc penchk bt dt ));

    #
    $str .=
        sprintf(("%10s" x 8) . "\n",
            $self->fs,
            $self->fd,
            $self->dc,
            $self->vc,
            $self->vdc,
            $self->penchk,
            $self->bt,
            $self->dt,
        );

    # Card 3
    $str .=
        sprintf("\$#%8s" . ("%10s" x 7) . "\n",
            qw( sfs sfm sst mst sfst sfmt fsf vsf ));

    #
    $str .=
        sprintf(("%10s" x 8) . "\n",
            $self->sfs,
            $self->sfm,
            defined $self->sst ? $self->sst : '',
            defined $self->mst ? $self->mst : '',
            $self->sfst,
            $self->sfmt,
            $self->fsf,
            $self->vsf,
        );

    # Trim horizontal whitespace
    $str =~ s/\h+\n/\n/g;

    # Return result
    return $str;
}

=back

=head1 DEPENDENCIES

=head1 BUGS AND LIMITATIONS

=head1 COPYRIGHT AND LICENSE

Copyright (c) 2021 Matthias Boljen

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

=cut

__PACKAGE__->meta->make_immutable;

1;
