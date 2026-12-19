A name is looked up in the module where it's written. A path that starts with `crate::` begins
at the crate's root instead, and one that starts with `super::` begins at the parent module.

At the top of `src/tickets.rt`, write `use crate::prices::{adult, child};`.
In `evening`, write `super::reduced(super::family())`.
