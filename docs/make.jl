# SPDX-License-Identifier: MPL-2.0
using Documenter
using RsrJuliaMintCheck

# A new package uses its module docstrings as the source of its API reference.
# A project with a hand-authored Documenter site supplies docs/src/index.md.
mktempdir() do generated
    source = joinpath(@__DIR__, "src")
    if !isdir(source)
        source = generated
        write(joinpath(source, "index.md"), """
        # RsrJuliaMintCheck

        ```@autodocs
        Modules = [RsrJuliaMintCheck]
        ```
        """)
    end
    makedocs(;
        root = @__DIR__,
        source = source,
        build = joinpath(@__DIR__, "build"),
        modules = [RsrJuliaMintCheck],
        sitename = string(nameof(RsrJuliaMintCheck)),
        doctest = true,
        remotes = nothing,
    )
end
