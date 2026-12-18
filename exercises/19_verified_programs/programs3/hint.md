`io::write` returns how many bytes Linux took, which may be fewer than it was handed. The claim
lets no byte go missing: whatever the program has read, it has to write.

In `write_all`, in `src/main.rt`, go on with what the write left:
`bytes = bytes.split_at(written).1;`. `./rattlings` then runs the program with `input.txt` as
its input, and it prints that file.
