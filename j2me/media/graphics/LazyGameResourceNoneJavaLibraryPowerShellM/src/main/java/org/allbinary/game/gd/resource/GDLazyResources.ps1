# Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

class GDLazyResources : JObject {
    [object] $imageResourceWidthArray = $null
    [object] $imageResourceHeightArray = $null
    [object] $requiredResourcesBeforeLoadingArray = $null
    static [object] $instance = $null

    static GDLazyResources() {
        [GDLazyResources]::instance = [GDLazyResources]::new().jinit_GDLazyResources_0()
    }

    [void] initFields_GDLazyResources() {
        $this.imageResourceWidthArray = [int[]]::new(0)
        $this.imageResourceHeightArray = [int[]]::new(0)
        $this.requiredResourcesBeforeLoadingArray = [object[]]::new(0)
    }

    [object] jinit_GDLazyResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_GDLazyResources()
        return $this
    }
    static [object] getInstance_0() {
        return [GDLazyResources]::instance
        return $null
    }
}


