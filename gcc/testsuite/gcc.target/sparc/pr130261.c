/* PR target/130261 */
/* { dg-do run } */
/* { dg-require-effective-target ultrasparc_hw } */
/* { dg-options "-O2 -mcpu=ultrasparc -mvis" } */

typedef int vec32 __attribute__((vector_size(8)));

vec32 a = { 9, 0 }, b = { 5, 5 };

__attribute__((noipa)) long
foo (vec32 a, vec32 b)
{
  return __builtin_vis_fcmpgt32 (a, b) & 2;
}

int
main (void)
{
  if (foo (a, b) != 2)
    __builtin_abort ();
  return 0;
}
