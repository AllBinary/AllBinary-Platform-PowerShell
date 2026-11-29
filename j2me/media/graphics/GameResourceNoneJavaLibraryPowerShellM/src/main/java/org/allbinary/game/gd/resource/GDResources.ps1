# Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

class GDResources : JObject {
    [object] $resourceStringArray = $null
    [object] $currentLayoutRequiredTotal = 0
    static [object] $instance = $null

    static GDResources() {
        [GDResources]::instance = [GDResources]::new().jinit_GDResources_0()
    }

    [void] initFields_GDResources() {
        $this.resourceStringArray = [object[]]::new(0)
    }

    [object] jinit_GDResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_GDResources()
        return $this
    }
    static [object] getInstance_0() {
        return [GDResources]::instance
        return $null
    }
}


