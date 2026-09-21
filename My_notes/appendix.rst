Appendix
========

.. _dipole-field-derivation:

Dipole Magnetic Field Derivation
--------------------------------

Full calculation goes here.

.. _alfven-speed-derivation:

Alfven Speed Derivation
-----------------------

Full calculation goes here.

Mass-Radius Relation for white dwarfs
-------------------------------------
Unlike normal stars, white dwarfs have inverse mass-radius relation: as mass increases, radius decreases. This is because white dwarfs are supported by electron degeneracy pressure, which behaves differently than thermal pressure in normal stars.

.. _cfl-condition:

CFL Condition
-------------
During one timestep, informationshould not move faster than the numerical methode can properly track on the grid. This is known as the Courant-Friedrichs-Lewy (CFL) condition, which is a stability condition for numerical simulations. The CFL condition states that the time step must be small enough such that the distance information can travel in one time step is less than the grid spacing. Mathematically, it can be expressed as:

.. math::

   \Delta t = \frac{C_{\text{CFL}}}{fastest signal speed} \min(\Delta x)

where :math:`C_{\text{CFL}}` is the Courant number, fastest speed means :math:`c_s+|v|_max` :math:`c_s` is the sound speed, and |v|_max is the maximum velocity, in mhd it will be :math:`v_A` the Alfvén speed, and :math:`\Delta x`is the grid spacings in each direction.

.. _magnetic-energy-constant-derivation:

Magnetic Energy Constant Derivation
-----------------------------------

Starting from the vector-potential prescription used in the FLASH
initialisation,

.. math::

   A_x=-yF,\qquad
   A_y=xF,\qquad
   A_z=0,

where

.. math::

   F(r,R)=
   \frac{4r_{0,B}^{\,3}B_0}
   {23\left(r_{0,B}^{\,2}+r^2\right)^{3/2}}
   \left[
   1+
   \frac{15r_{0,B}^{\,2}
   \left(r_{0,B}^{\,2}+R^2\right)}
   {8\left(r_{0,B}^{\,2}+r^2\right)^2}
   \right],

and

.. math::

   r^2=x^2+y^2+z^2,
   \qquad
   R^2=x^2+y^2.

The magnetic field is obtained from the vector potential through
:math:`\mathbf{B}=\nabla\times\mathbf{A}`. [#em]_

For convenience, define

.. math::

   a\equiv r_{0,B}.

Using cylindrical coordinates,

.. math::

   x=R\cos\phi,
   \qquad
   y=R\sin\phi,

the vector potential becomes

.. math::

   \begin{aligned}
   \mathbf{A}
   &=
   (-yF,xF,0)\\
   &=
   (-R\sin\phi\,F,
   R\cos\phi\,F,0).
   \end{aligned}

Since the azimuthal unit vector is [#spherical]_

.. math::

   \hat{\boldsymbol{\phi}}
   =
   (-\sin\phi,\cos\phi,0),

the vector potential can be written as

.. math::

   \mathbf{A}
   =
   RF\,\hat{\boldsymbol{\phi}},

so that

.. math::

   A_\phi=RF.

Using

.. math::

   R=r\sin\theta,

we therefore obtain

.. math::

   A_\phi=r\sin\theta\,F.

Introduce the dimensionless radial coordinate

.. math::

   s=\frac{r}{a}.

Thus,

.. math::

   r=as,
   \qquad
   R=as\sin\theta.

Substituting these relations into the expression for :math:`F` gives

.. math::

   F=
   \frac{4a^3B_0}
   {23[a^2(1+s^2)]^{3/2}}
   \left[
   1+
   \frac{
   15a^2[a^2+a^2s^2\sin^2\theta]
   }
   {
   8[a^2(1+s^2)]^2
   }
   \right].

Since

.. math::

   [a^2(1+s^2)]^{3/2}
   =
   a^3(1+s^2)^{3/2},

the powers of :math:`a` cancel and

.. math::

   F=
   B_0
   \frac{4}
   {23(1+s^2)^{3/2}}
   \left[
   1+
   \frac{
   15(1+s^2\sin^2\theta)
   }
   {
   8(1+s^2)^2
   }
   \right].

Define the dimensionless function :math:`f(s,\theta)` through

.. math::

   F=B_0f(s,\theta),

with

.. math::

   f(s,\theta)=
   \frac{4}
   {23(1+s^2)^{3/2}}
   \left[
   1+
   \frac{
   15(1+s^2\sin^2\theta)
   }
   {
   8(1+s^2)^2
   }
   \right].

Equivalently,

.. math::

   f=
   \frac{4}{23}(1+s^2)^{-3/2}
   +
   \frac{15}{46}
   (1+s^2\sin^2\theta)
   (1+s^2)^{-7/2}.

The physical azimuthal component of the vector potential is therefore

.. math::

   A_\phi
   =
   B_0r\sin\theta\,f(s,\theta).

At the centre, where :math:`s=0`,

.. math::

   \begin{aligned}
   f(0,\theta)
   &=
   \frac{4}{23}
   +
   \frac{15}{46}\\
   &=
   \frac{8}{46}
   +
   \frac{15}{46}\\
   &=
   \frac{23}{46}\\
   &=
   \frac{1}{2}.
   \end{aligned}

Hence, close to the centre,

.. math::

   A_\phi
   \simeq
   \frac{1}{2}B_0r\sin\theta.

This is the vector-potential form of a locally uniform magnetic field
directed along the :math:`z` axis, confirming that :math:`B_0`
represents the central magnetic-field strength. [#em]_

For an axisymmetric vector potential containing only an azimuthal
component,

.. math::

   \mathbf{A}
   =
   A_\phi\hat{\boldsymbol{\phi}},

the curl in spherical coordinates gives [#spherical]_

.. math::

   B_r=
   \frac{1}{r\sin\theta}
   \frac{\partial}{\partial\theta}
   \left(
   \sin\theta A_\phi
   \right),

.. math::

   B_\theta=
   -\frac{1}{r}
   \frac{\partial}{\partial r}
   \left(
   rA_\phi
   \right),

and

.. math::

   B_\phi=0.

Substituting

.. math::

   A_\phi=
   B_0r\sin\theta\,f

into the radial component gives

.. math::

   B_r
   =
   \frac{1}{r\sin\theta}
   \frac{\partial}{\partial\theta}
   \left(
   B_0r\sin^2\theta\,f
   \right).

Since :math:`B_0` and :math:`r` are independent of :math:`\theta`,

.. math::

   B_r
   =
   \frac{B_0}{\sin\theta}
   \frac{\partial}{\partial\theta}
   \left(
   \sin^2\theta\,f
   \right).

Applying the product rule,

.. math::

   \frac{\partial}{\partial\theta}
   \left(
   \sin^2\theta f
   \right)
   =
   2\sin\theta\cos\theta\,f
   +
   \sin^2\theta
   \frac{\partial f}{\partial\theta}.

Therefore,

.. math::

   \frac{B_r}{B_0}
   =
   2\cos\theta\,f
   +
   \sin\theta
   \frac{\partial f}{\partial\theta}.

Similarly,

.. math::

   B_\theta
   =
   -\frac{1}{r}
   \frac{\partial}{\partial r}
   \left(
   B_0r^2\sin\theta\,f
   \right).

Because

.. math::

   r=as,

we have

.. math::

   \frac{\partial}{\partial r}
   =
   \frac{1}{a}
   \frac{\partial}{\partial s}.

Therefore,

.. math::

   \frac{B_\theta}{B_0}
   =
   -\sin\theta
   \left(
   2f+
   s\frac{\partial f}{\partial s}
   \right).

Starting from

.. math::

   f=
   \frac{4}{23}(1+s^2)^{-3/2}
   +
   \frac{15}{46}
   (1+s^2\sin^2\theta)
   (1+s^2)^{-7/2},

the derivative with respect to :math:`\theta` is

.. math::

   \frac{\partial f}{\partial\theta}
   =
   \frac{15}{46}
   (1+s^2)^{-7/2}
   \frac{\partial}{\partial\theta}
   \left(
   1+s^2\sin^2\theta
   \right).

Since

.. math::

   \frac{\partial}{\partial\theta}
   \sin^2\theta
   =
   2\sin\theta\cos\theta,

we obtain

.. math::

   \frac{\partial f}{\partial\theta}
   =
   \frac{15}{23}
   s^2\sin\theta\cos\theta
   (1+s^2)^{-7/2}.

The derivative with respect to :math:`s` is

.. math::

   \frac{\partial f}{\partial s}
   =
   \frac{\partial}{\partial s}
   \left[
   \frac{4}{23}(1+s^2)^{-3/2}
   \right]
   +
   \frac{\partial}{\partial s}
   \left[
   \frac{15}{46}
   (1+s^2\sin^2\theta)
   (1+s^2)^{-7/2}
   \right].

The derivative of the first term is

.. math::

   \frac{\partial}{\partial s}
   \left[
   \frac{4}{23}(1+s^2)^{-3/2}
   \right]
   =
   -\frac{12s}{23}
   (1+s^2)^{-5/2}.

Applying the product rule to the second term gives

.. math::

   \frac{15}{46}
   \left[
   2s\sin^2\theta
   (1+s^2)^{-7/2}
   -
   7s
   (1+s^2\sin^2\theta)
   (1+s^2)^{-9/2}
   \right].

Hence,

.. math::

   \frac{\partial f}{\partial s}
   =
   -\frac{12s}{23}
   (1+s^2)^{-5/2}
   +
   \frac{15s}{23}
   \sin^2\theta
   (1+s^2)^{-7/2}
   -
   \frac{105s}{46}
   (1+s^2\sin^2\theta)
   (1+s^2)^{-9/2}.

Substitution into the expression for :math:`B_r` gives

.. math::

   \boxed{
   \frac{B_r}{B_0}
   =
   \frac{
   \left[
   8s^4
   +16s^2
   +23
   +30s^2\sin^2\theta
   \right]\cos\theta
   }
   {
   23(1+s^2)^{7/2}
   }
   }.

Similarly, substitution into the expression for :math:`B_\theta`
gives

.. math::

   \boxed{
   \frac{B_\theta}{B_0}
   =
   \frac{
   \left[
   8s^6
   +45s^4\sin^2\theta
   -60s^2\sin^2\theta
   +51s^2
   -46
   \right]\sin\theta
   }
   {
   46(1+s^2)^{9/2}
   }
   }.

At the centre, :math:`s=0`, these reduce to

.. math::

   B_r=B_0\cos\theta,

and

.. math::

   B_\theta=-B_0\sin\theta.

Consequently,

.. math::

   \begin{aligned}
   B^2
   &=
   B_r^2+B_\theta^2\\
   &=
   B_0^2
   \left(
   \cos^2\theta+\sin^2\theta
   \right)\\
   &=
   B_0^2.
   \end{aligned}

Thus,

.. math::

   \boxed{
   B(r=0)=B_0
   }.

The magnetic-energy density in Gaussian-CGS units is [#energy]_

.. math::

   u_B=\frac{B^2}{8\pi},

and therefore the total magnetic energy is

.. math::

   E_{\rm mag}
   =
   \int_V
   \frac{B^2}{8\pi}\,dV.

Since :math:`B_\phi=0`,

.. math::

   B^2=B_r^2+B_\theta^2.

Define dimensionless field components

.. math::

   b_r\equiv\frac{B_r}{B_0},
   \qquad
   b_\theta\equiv\frac{B_\theta}{B_0}.

Then

.. math::

   B^2
   =
   B_0^2
   \left(
   b_r^2+b_\theta^2
   \right).

The magnetic energy therefore becomes

.. math::

   E_{\rm mag}
   =
   \frac{B_0^2}{8\pi}
   \int_V
   \left(
   b_r^2+b_\theta^2
   \right)dV.

The spherical-coordinate volume element is [#spherical]_

.. math::

   dV=
   r^2\sin\theta\,
   dr\,d\theta\,d\phi.

Thus,

.. math::

   E_{\rm mag}
   =
   \frac{B_0^2}{8\pi}
   \int_0^{R_{\rm WD}}
   r^2dr
   \int_0^\pi
   \left(
   b_r^2+b_\theta^2
   \right)
   \sin\theta\,d\theta
   \int_0^{2\pi}d\phi.

The magnetic configuration is axisymmetric, so

.. math::

   \int_0^{2\pi}d\phi
   =
   2\pi.

Hence,

.. math::

   E_{\rm mag}
   =
   \frac{B_0^2}{4}
   \int_0^{R_{\rm WD}}
   r^2dr
   \int_0^\pi
   \left(
   b_r^2+b_\theta^2
   \right)
   \sin\theta\,d\theta.

Using

.. math::

   r=as,
   \qquad
   dr=a\,ds,

gives

.. math::

   r^2dr
   =
   a^3s^2ds.

Define

.. math::

   S\equiv
   \frac{R_{\rm WD}}{a}
   =
   \frac{R_{\rm WD}}{r_{0,B}}.

The magnetic energy can then be written as

.. math::

   E_{\rm mag}
   =
   \frac{B_0^2a^3}{4}
   \int_0^S
   s^2ds
   \int_0^\pi
   \left(
   b_r^2+b_\theta^2
   \right)
   \sin\theta\,d\theta.

This directly shows the scaling

.. math::

   \boxed{
   E_{\rm mag}
   \propto
   B_0^2r_{0,B}^3
   }.

The remaining integral is dimensionless and depends only on the
geometry of the imposed magnetic-field profile.

For the angular integration, define

.. math::

   \mu=\cos\theta.

Then

.. math::

   d\mu=-\sin\theta\,d\theta,

and

.. math::

   \sin^2\theta=1-\mu^2.

Therefore,

.. math::

   \int_0^\pi
   (b_r^2+b_\theta^2)
   \sin\theta\,d\theta
   =
   \int_{-1}^{1}
   (b_r^2+b_\theta^2)\,d\mu.

Substituting the expressions for :math:`b_r` and :math:`b_\theta`,
expanding the squared terms, and performing the polynomial angular
integration gives

.. math::

   \int_0^\pi
   (b_r^2+b_\theta^2)
   \sin\theta\,d\theta
   =
   \frac{
   64s^{12}
   +576s^{10}
   +1928s^8
   +2520s^6
   +1833s^4
   +1472s^2
   +1058
   }
   {
   529(1+s^2)^9
   }.

Substitution into the magnetic-energy integral gives

.. math::

   E_{\rm mag}
   =
   \frac{B_0^2a^3}{4}
   \int_0^S
   \frac{
   64s^{14}
   +576s^{12}
   +1928s^{10}
   +2520s^8
   +1833s^6
   +1472s^4
   +1058s^2
   }
   {
   529(1+s^2)^9
   }
   ds.

Since

.. math::

   4\times529=2116,

the expression becomes

.. math::

   \boxed{
   E_{\rm mag}
   =
   B_0^2a^3
   \frac{1}{2116}
   \int_0^S
   \frac{
   64s^{14}
   +576s^{12}
   +1928s^{10}
   +2520s^8
   +1833s^6
   +1472s^4
   +1058s^2
   }
   {
   (1+s^2)^9
   }
   ds
   }.

Define the dimensionless geometrical coefficient

.. math::

   C(S)
   =
   \frac{1}{2116}
   \int_0^S
   \frac{
   64s^{14}
   +576s^{12}
   +1928s^{10}
   +2520s^8
   +1833s^6
   +1472s^4
   +1058s^2
   }
   {
   (1+s^2)^9
   }
   ds.

Therefore,

.. math::

   \boxed{
   E_{\rm mag}
   =
   C\left(
   \frac{R_{\rm WD}}{r_{0,B}}
   \right)
   B_0^2r_{0,B}^3
   }.

For :math:`r_{0,B}\ll R_{\rm WD}`,

.. math::

   S=
   \frac{R_{\rm WD}}{r_{0,B}}
   \gg1,

and the upper integration limit can be approximated by infinity,

.. math::

   C_\infty
   =
   \frac{1}{2116}
   \int_0^\infty
   \frac{
   64s^{14}
   +576s^{12}
   +1928s^{10}
   +2520s^8
   +1833s^6
   +1472s^4
   +1058s^2
   }
   {
   (1+s^2)^9
   }
   ds.

Introduce

.. math::

   J_n
   =
   \int_0^\infty
   \frac{s^{2n}}
   {(1+s^2)^9}\,ds.

With

.. math::

   u=s^2,

we have

.. math::

   ds=
   \frac{du}{2\sqrt{u}},

so

.. math::

   J_n
   =
   \frac{1}{2}
   \int_0^\infty
   u^{n-\frac{1}{2}}
   (1+u)^{-9}\,du.

Using Euler's beta-function identity [#beta]_

.. math::

   \int_0^\infty
   \frac{u^{p-1}}
   {(1+u)^{p+q}}\,du
   =
   B(p,q)
   =
   \frac{
   \Gamma(p)\Gamma(q)
   }
   {
   \Gamma(p+q)
   },

we obtain

.. math::

   J_n
   =
   \frac{1}{2}
   B\left(
   n+\frac{1}{2},
   \frac{17}{2}-n
   \right).

The required integrals are therefore

.. math::

   J_1=
   \frac{429\pi}{65536},

.. math::

   J_2=
   \frac{99\pi}{65536},

.. math::

   J_3=
   \frac{45\pi}{65536},

.. math::

   J_4=
   \frac{35\pi}{65536},

.. math::

   J_5=
   \frac{45\pi}{65536},

.. math::

   J_6=
   \frac{99\pi}{65536},

and

.. math::

   J_7=
   \frac{429\pi}{65536}.

Consequently,

.. math::

   C_\infty
   =
   \frac{1}{2116}
   \left[
   64J_7
   +576J_6
   +1928J_5
   +2520J_4
   +1833J_3
   +1472J_2
   +1058J_1
   \right].

Substituting the values of :math:`J_n` gives

.. math::

   C_\infty
   =
   \frac{\pi}
   {2116\times65536}
   \left[
   64(429)
   +576(99)
   +1928(45)
   +2520(35)
   +1833(45)
   +1472(99)
   +1058(429)
   \right].

The quantity inside the square brackets is

.. math::

   941535.

Therefore,

.. math::

   C_\infty
   =
   \frac{
   941535\pi
   }
   {
   2116\times65536
   }.

Since

.. math::

   2116\times65536
   =
   138674176,

we obtain

.. math::

   C_\infty
   =
   \frac{
   941535\pi
   }
   {
   138674176
   }
   =
   0.0213299947.

Thus,

.. math::

   \boxed{
   C_\infty\simeq0.02133
   }.

The magnetic energy associated with this particular vector-potential
prescription is therefore

.. math::

   \boxed{
   E_{\rm mag}
   \simeq
   0.02133\,
   B_0^2r_{0,B}^3
   }.

Here :math:`B_0` is expressed in gauss and :math:`r_{0,B}` in
centimetres; because Gaussian-CGS units have been used, the resulting
magnetic energy is expressed in ergs. [#energy]_

The numerical coefficient :math:`0.02133` is therefore not an
arbitrarily chosen fitting parameter, but follows from integrating the
magnetic-energy density over the spatial geometry generated by the
chosen vector-potential prescription.

.. [#em] D. J. Griffiths, *Introduction to Electrodynamics*, 4th ed.,
   Pearson (2013), discussion of the magnetic vector potential
   :math:`\mathbf{B}=\nabla\times\mathbf{A}`.

.. [#spherical] G. B. Arfken, H. J. Weber, and F. E. Harris,
   *Mathematical Methods for Physicists*, 7th ed., Academic Press
   (2013), vector differential operators in spherical coordinates.

.. [#energy] J. D. Jackson, *Classical Electrodynamics*, 3rd ed.,
   Wiley (1998), electromagnetic energy density in Gaussian-CGS units.

.. [#beta] NIST Digital Library of Mathematical Functions,
   Section 5.12, Beta Function, Euler beta integral.