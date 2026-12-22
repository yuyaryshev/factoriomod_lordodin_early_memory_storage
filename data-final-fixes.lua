local technologies = data.raw.technology
local module = data.raw.module["efficiency-module"] and "efficiency-module" or "effectivity-module"
if not technologies[module] then return end
for _, spec in ipairs({
    {"memory-unit", "memory-unit", "steel-chest"},
    {"fluid-memory-storage", "fluid-memory-unit", "storage-tank"}
}) do
    local tech = technologies[spec[1]]
    if tech and tech.unit then
        tech.prerequisites = spec[1] == "fluid-memory-storage" and technologies["memory-unit"]
            and {"memory-unit"} or {"fluid-handling", module}
        tech.unit.ingredients = {{"automation-science-pack", 1}, {"logistic-science-pack", 1}}
        tech.unit.time = 10
    end
    local recipe = data.raw.recipe[spec[2]]
    if recipe then
        recipe.ingredients = {{type = "item", name = spec[3], amount = 16},
                              {type = "item", name = module, amount = 16}}
    end
end
