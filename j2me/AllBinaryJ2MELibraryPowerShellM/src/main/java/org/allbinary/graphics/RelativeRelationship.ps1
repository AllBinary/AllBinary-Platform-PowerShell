# Generated Code Do Not Modify
# package org.allbinary.graphics

class RelativeRelationship : JObject {
    [object] $typesAllowedList = $null
    [object] $x = 0
    [object] $y = 0
    [object] $z = 0
    static [object] $NULL_RELATIVE_RELATIONSHIP = $null

    static RelativeRelationship() {
        [RelativeRelationship]::NULL_RELATIVE_RELATIONSHIP = [RelativeRelationship]::new().jinit_RelativeRelationship_2([PointFactory]::getInstance_0().ZERO_ZERO, [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())
    }

    [void] initFields_RelativeRelationship() {
    }
    [object] jinit_RelativeRelationship_2($point, $typesAllowedList_l) {
        $this.jinit_JObject_0()
        $this.initFields_RelativeRelationship()
        $this.x = $point.getX_0()
        $this.y = $point.getY_0()
        $this.z = $point.getZ_0()
        $this.typesAllowedList = $typesAllowedList_l
        return $this
    }
    [object] getX_0() {
        return $this.x
        return $null
    }
    [object] getY_0() {
        return $this.y
        return $null
    }
    [object] getZ_0() {
        return $this.z
        return $null
    }
    [object] getTypesAllowedList_0() {
        return $this.typesAllowedList
        return $null
    }
    [void] setTypesAllowedList_1($typesAllowedList_l) {
        $this.typesAllowedList = $typesAllowedList_l
    }
}


