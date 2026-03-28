-- Define the Dinosaur data module without comments
local DinosaurData = {}

DinosaurData.data = {
    Tyrannosaurus = {
        health = 100,
        attack = 20,
        speed = 15,
    },
    Triceratops = {
        health = 120,
        attack = 15,
        speed = 10,
    },
    Velociraptor = {
        health = 70,
        attack = 25,
        speed = 20,
    },
}

function DinosaurData:getDinosaur(name)
    return self.data[name]
end

return DinosaurData