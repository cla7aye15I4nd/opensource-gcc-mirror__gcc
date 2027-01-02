! { dg-do run }

program main
  implicit none
  type t
    character(2,4) :: s
    integer :: guard1(20)
    character(3,4) :: a(5)
    integer :: guard2(20)
  end type
  type(t) :: x
  character(2,4) :: s
  character(3,4) :: a(5)
  character(10) :: conv(2) = ['swap      ', 'native    ']
  integer :: i, k

  s = char (300, 4) // char (97, 4)
  a = [(char (300 + i, 4) // char (97, 4) // char (70000 + i, 4), i = 1, 5)]
  do k = 1, 2
    open (10, form="unformatted", status="scratch", convert=conv(k)) ! { dg-warning "Extension: CONVERT" }
    write (10) s, a
    rewind (10)
    x%s = 4_""
    x%a = 4_""
    x%guard1 = 1
    x%guard2 = 1
    read (10) x%s, x%a
    if (x%s /= s) stop 1
    if (any (x%a /= a)) stop 2
    if (any (x%guard1 /= 1)) stop 3
    if (any (x%guard2 /= 1)) stop 4
    close (10)
  end do
end program main
