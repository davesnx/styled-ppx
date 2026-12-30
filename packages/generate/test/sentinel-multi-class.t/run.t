A block has one class, so an index entry with several classes (space-
separated in the `[@@@css.bindings ...]` payload) is a binding with several
blocks, for example two branch arms. A selector cannot name it.

  $ cat > a.ml <<EOF
  > [@@@css.bindings [("A.multi", "atom1 atom2 atom3")]]
  > let multi = CSS.make "atom1 atom2 atom3" []
  > EOF

  $ cat > b.ml <<EOF
  > [@@@css ".target.\000A.multi\000{color:red;}"]
  > [@@@css.refs [("A.multi", "b.ml", 1, 0, 7)]]
  > let _ = A.multi
  > EOF

  $ styled-ppx.generate a.ml b.ml
  styled-ppx: b.ml: selector reference `A.multi` names a binding with several [%css] blocks (atom1 atom2 atom3). A selector can only reference a binding with one block.
  [1]
