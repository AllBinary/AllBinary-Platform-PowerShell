# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas

class Grid : JObject {
    [object] $grid = $null
    [object] $isGridOn = $false
    [object] $isGridPossible = $false
    [object] $zoom = 0
    [object] $isChanged = $false

    [void] initFields_Grid() {
        $this.isGridOn = $true
        $this.isGridPossible = $false
        $this.zoom = 3
        $this.isChanged = $true
    }
    [object] jinit_Grid_0() {
        $this.jinit_JObject_0()
        $this.initFields_Grid()
        return $this
    }
    [object] jinit_Grid_1($grid_l) {
        $this.jinit_JObject_0()
        $this.initFields_Grid()
        $this.grid = $grid_l.grid
        $this.showGrid_1($grid_l.isGridOn)
        $this.isGridPossible = $grid_l.isGridPossible
        $this.setZoom_1($grid_l.getZoom_0())
        return $this
    }
    [object] isGridOn_0() {
        return $this.isGridOn
        return $null
    }
    [object] isGridPossible_0() {
        return $this.isGridPossible
        return $null
    }
    [object] getGrid_0() {
        return $this.grid
        return $null
    }
    [object] getZoom_0() {
        return $this.zoom
        return $null
    }
    [void] showGrid_1($value) {
        $this.isGridOn = $value
    }
    [void] setZoom_1($zoom_l) {
        $this.zoom = $zoom_l
        if (($this.zoom -lt 1)) {
            $zoom_l = 1
        }
        $this.isChanged = $true
    }
}


