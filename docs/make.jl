using EconomicScenarioGenerators
using Documenter
using DocumenterCodeBlocks

DocMeta.setdocmeta!(EconomicScenarioGenerators, :DocTestSetup, :(using EconomicScenarioGenerators); recursive=true)

makedocs(;
    modules=[EconomicScenarioGenerators],
    authors="Alec Loudenback <alecloudenback@gmail.com> and contributors",
    repo="https://github.com/JuliaActuary/EconomicScenarioGenerators.jl/blob/{commit}{path}#{line}",
    sitename="EconomicScenarioGenerators.jl",
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical="https://docs.juliaactuary.org/EconomicScenarioGenerators/stable/",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
        "API" => "API.md"
    ],
    plugins=[CodeBlocks()],
)

deploydocs(;
    repo="github.com/JuliaActuary/EconomicScenarioGenerators.jl",
    devbranch="main",
)
