# Copyright 2020 Matthias Boljen. All rights reserved.
#
# Created:        Mo 2020-04-06 13:20:52 CEST
# Last Modified:  Wed 2021-10-20 12:07:22 CEST
#
# This program is free software; you can redistribute it and/or
# modify it under the same terms as Perl itself.

package CAE::DYNA::Keyword::Constrained_Nodal_Rigid_Body;

use Moose;
use namespace::autoclean;

use Data::Dumper;
use CAE::DYNA::Helpers;

extends 'CAE::DYNA::Keyword';

has '+name' => (
    default => '*CONSTRAINED_NODAL_RIGID_BODY',
);

has '+title_ok' => (
    default => 1,
);

has 'pid' => (
    is       => 'rw',
    isa      => 'Int',
    required => 1,
);

has 'cid' => (
    is  => 'rw',
    isa => 'Int',
    default => 0,
);

has 'nsid' => (
    is  => 'rw',
    isa => 'Maybe[Int]',
);

has 'pnode' => (
    is  => 'rw',
    isa => 'Int',
    default => 0,
);

has 'iprt' => (
    is  => 'rw',
    isa => 'Int',
    default => 0,
);

has 'drflag' => (
    is  => 'rw',
    isa => 'Int',
    default => 0,
);

has 'rrflag' => (
    is  => 'rw',
    isa => 'Int',
    default => 0,
);



=head1 NAME

CAE::DYNA::Keyword::Constrained_Nodal_Rigid_Body - Module for handling keyword

=head1 VERSION

=head1 SYNOPSIS

    use CAE::DYNA::Keyword::Constrained_Nodal_Rigid_Body;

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
    return $self->pid;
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
    my ($title) =
        ($keyword =~ m/\_TITLE$/i) ?
            CAE::DYNA::Helpers::unpackundef('A80', shift @card) : undef;

    #
    my ($pid, $cid, $nsid, $pnode, $iprt, $drflag, $rrflag) =
        CAE::DYNA::Helpers::unpackundef('A10' x 6, $card[0]);

    #
    my $new = __PACKAGE__->new({
        name   => $keyword,
        host   => $host,
        pid    => $pid,
        cid    => $cid,
        nsid   => $nsid,
        pnode  => $pnode,
        iprt   => $iprt,
        drflag => $drflag,
        rrflag => $rrflag,
    });

    # Set title
    $new->title($title);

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
    if (defined $self->title)
    {
        $str .= sprintf("\$#%78s\n", qw(title));
        $str .= sprintf("%-80s\n", $self->title);
    }

    #
    $str .=
        sprintf("\$#%8s" . ("%10s" x 6) . "\n",
            qw( pid cid nsid pnode iprt drflag rrflag ));

    #
    $str .=
        sprintf(("%10s" x 7) . "\n",
            $self->pid,
            $self->cid,
            defined $self->nsid ? $self->nsid : '',
            $self->pnode,
            $self->iprt,
            $self->drflag,
            $self->rrflag );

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
