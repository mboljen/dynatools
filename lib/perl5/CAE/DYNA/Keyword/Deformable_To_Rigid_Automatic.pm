# Copyright 2023 Matthias Boljen. All rights reserverd.
#
# Created:        Sat 2023-12-02 21:03:30 CET (boljen)
# Last Modified:  Sat 2023-12-02 21:56:04 CET (boljen)
#
# This program is free software; you can redistribute it and/or
# modify it under the same terms as Perl itself.

package CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic;

use Moose;
use namespace::autoclean;

use CAE::DYNA::Helpers;

extends 'CAE::DYNA::Keyword';

has '+name' => (
    default => '*DEFORMABLE_TO_RIGID_AUTOMATIC',
);

# Card 1

has 'swset' => (
    is       => 'rw',
    isa      => 'Int',
);

has 'code' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'time1' => (
    is       => 'rw',
    isa      => 'Maybe[Num]',
);

has 'time2' => (
    is       => 'rw',
    isa      => 'Maybe[Num]',
);

has 'time3' => (
    is       => 'rw',
    isa      => 'Maybe[Num]',
);

has 'entno' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'relsw' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'paired' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

# Card 2

has 'nrbf' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'ncsf' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'rwf' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'dtmax' => (
    is       => 'rw',
    isa      => 'Maybe[Num]',
);

has 'd2r' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'r2d' => (
    is       => 'rw',
    isa      => 'Maybe[Int]',
);

has 'offset' => (
    is       => 'rw',
    isa      => 'Maybe[Num]',
);

has 'objects' => (
    is      => 'rw',
    isa     => 'CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Objects',
    default => sub {
        CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Objects->new();
    },
);

#-------------------------------------------------------------------------------
#     S U B - C L A S S
#-------------------------------------------------------------------------------

{
    package CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Objects;

    #
    use Moose;

    #
    has '_objects' => (
        is      => 'ro',
        isa     => 'ArrayRef[CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Object]',
        traits  => [ 'Array' ],
        default => sub { [] },
        handles => {
            count    => 'count',
            is_empty => 'is_empty',
            all      => 'elements',
            get      => 'get',
            pop      => 'pop',
            push     => 'push',
            shift    => 'shift',
            unshift  => 'unshift',
            sort     => 'sort',
        },
    );

    sub save
    {
        #
        my ($self, $params) = @_;

        #
        my $pid   = $params->{pid};
        my $mrb   = $params->{mrb};
        my $ptype = $params->{ptype};

        #
        my $object = CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Object->new({
                pid   => $pid,
                mrb   => $mrb,
                ptype => $ptype,
        });

        #
        $self->push($object);
    }

    package CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic::Object;

    use Moose;

    has 'pid'   => ( is => 'rw', isa => 'Int', required => 1  );
    has 'mrb'   => ( is => 'rw', isa => 'Maybe[Int]', default  => 0  );
    has 'ptype' => ( is => 'rw', isa => 'Str', required => 1  );

}

=head1 NAME

CAE::DYNA::Keyword::Deformable_To_Rigid_Automatic - Module for handling LS-DYNA keyword *DEFORMABLE_TO_RIGID_AUTOMATIC

=head1 VERSION

=head1 SYNOPSIS

   use CAE::DYNA::Keyword::Deformable_to_Rigid_Automatic;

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
    return $self->swset;
}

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

    my ($buffer_min, $buffer_max) = (1, scalar @{$buffer});

    my @result;

    my @card = @{$buffer};

    # Get data of first card
    my ($swset,$code,$time1,$time2,$time3,$entno,$relsw,$paired) =
        CAE::DYNA::Helpers::unpackundef('A10' x 8, $card[0]);

    # Get data of second card
    my ($nrbf,$ncsf,$rwf,$dtmax,$d2r,$r2d,$offset) =
        CAE::DYNA::Helpers::unpackundef('A10' x 7, $card[1]);

    my $new = __PACKAGE__->new({
            swset  => $swset,
            code   => $code,
            time1  => $time1,
            time2  => $time2,
            time3  => $time3,
            entno  => $entno,
            relsw  => $relsw,
            paired => $paired,
            nrbf   => $nrbf,
            ncsf   => $ncsf,
            rwf    => $rwf,
            dtmax  => $dtmax,
            d2r    => $d2r,
            r2d    => $r2d,
            offset => $offset,
    });

    #
    if (defined $d2r and $d2r > 0 and (not defined $r2d or $r2d == 0))
    {
        #
        die "Number of deformable parts D2R mismatch number of cards"
            unless $#card = $d2r + 1;

        # Loop over complete stack
        for my $i (2 .. $#card)
        {
            #
            my ($pid,$mrb,$ptype) =
                CAE::DYNA::Helpers::unpackundef('A10' x 3, $card[$i]);

            # Push object to set
            $new->objects->save({ pid => $pid, $mrb => $mrb, ptype => $ptype });

        }
    }
    elsif ((not defined $d2r or $d2r == 0) and defined $r2d and $r2d > 0)
    {
        #
        die "Number of rigid parts R2D mismatch number of cards"
            unless $#card = $r2d + 1;

        #
        for my $i (2 .. $#card)
        {
            #
            my ($pid, $ptype) =
                CAE::DYNA::Helpers::unpackundef('A10' x 2, $card[$i]);

            # Push object to set
            $new->objects->save({ pid => $pid, ptype => $ptype });

        }
    }
    else {

        #
        die "Number of parts mismatch number of cards"
            unless (not defined $r2d or $r2d == 0)
               and (not defined $d2r or $d2r == 0) and $#card != 1;

    }
}


#-------------------------------------------------------------------------------
#     S T R I N G I F Y
#-------------------------------------------------------------------------------

=item stringify

Prints the switch in keyword format.

=cut

sub stringify
{
    #
    my ($self) = @_;

    #
    my $str = $self->name . "\n";

    #
    $str .=
        sprintf(
            "\$#%8s". ("%10s" x 7) . "\n",
                qw( swset code time1 time2 time3 entno relsw paired ));

    #
    $str .=
        sprintf(("%10s" x 8) . "\n",
            $self->swset,
            defined $self->code   ? $self->code   : '',
            defined $self->time1  ? $self->time1  : '',
            defined $self->time2  ? $self->time2  : '',
            defined $self->time3  ? $self->time3  : '',
            defined $self->entno  ? $self->entno  : '',
            defined $self->relsw  ? $self->relsw  : '',
            defined $self->paired ? $self->paired : '' );

    #
    $str .=
        sprintf(
            "\$#%8s". ("%10s" x 6) . "\n",
                qw( nrbf ncsf rwf dtmax d2r r2d offset ));

    #
    $str .=
        sprintf(("%10s" x 7) . "\n",
            defined $self->nrbf   ? $self->nrbf   : '',
            defined $self->ncsf   ? $self->ncsf   : '',
            defined $self->rwf    ? $self->rwf    : '',
            defined $self->dtmax  ? $self->dtmax  : '',
            defined $self->d2r    ? $self->d2r    : '',
            defined $self->r2d    ? $self->r2d    : '',
            defined $self->offset ? $self->offset : '');

    #
    if (defined $self->d2r and $self->d2r > 0 and
       (not defined $self->r2d or $self->r2d == 0))
    {
        #
        die "Number of objects incompatible to parameter D2R"
            unless $self->d2r == $self->objects->count;

        #
        $str .= sprintf("\$#%8s%10s%10s\n", qw( pid mrb ptype ));

        for my $obj ($self->objects->all)
        {
            #
            $str .= sprintf(("%10s" x 3) . "\n",
                        $obj->pid,
                        defined $obj->mrb ? $obj->mrb : '',
                        $obj->ptype);
        }

        # Trim horizontal whitespace
        $str =~ s/\h+\n/\n/g;

    }
    elsif ((not defined $self->d2r or $self->d2r == 0) and
            defined $self->r2d and $self->r2d > 0)
    {
        #
        die "Number of objects incompatible to parameter R2D"
            unless $self->r2d == $self->objects->count;

        #
        $str .= sprintf("\$#8s%10s\n", qw( pid ptype ));

        #
        for my $obj ($self->objects->all)
        {
            #
            $str .= sprintf(("%10s" x 2) . "\n",
                        $obj->pid, $obj->ptype);
        }

        # Trim horizontal whitespace
        $str =~ s/\h+\n/\n/g;
    }
    else {

        #
        die "Invalid specification of objects"
            unless $self->objects->count == 0;

    }

    return $str;
}

=back

=head1 DIAGNOSTICS

=head1 CONFIGURATION AND ENVIRONMENT

=head1 DEPENDENCIES

=head1 INCOMPATIBILITIES

=head1 BUGS AND LIMITATIONS

=head1 LICENSE AND COPYRIGHT

Copyright (c) 2023 Matthias Boljen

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

1; # Magic true value required at end of module
