# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellType : JObject {
    [object] $logUtil = $null
    [object] $name = $null
    [object] $cost = 0
    [object] $types = $null

    [void] initFields_BasicTopViewGeographicMapCellType() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] createType_3($name_l, $type, $cost_l) {
        $types_l = [BasicArrayListS]::new().jinit_BasicArrayListS_1(1)
        $types_l.add_1($type)
        return [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($name_l, $types_l, $cost_l)
        return $null
    }
    [object] jinit_BasicTopViewGeographicMapCellType_3($name_l, $types_l, $cost_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicTopViewGeographicMapCellType()
        $size = $types_l.size_0()
        $typeArray = [int[]]::new($size)
        $typeAsInteger = $null
        $type = 0
        $index = 0
        for (; ($index -lt $size); $index++) {
            $typeAsInteger = ($types_l.get_1($index))
            $type = $typeAsInteger.intValue_0()
            if (([JR]::isNull([GeographicMapCellTypeFactory]::getInstance_0().getGeographicMapCellTypeArray_0()[$type]))) {
                [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4($name_l, $type, $cost_l, 0)
            } else {
            }
            $typeArray[$index] = $type
        }
        $this.name = $name_l
        $this.cost = $cost_l
        $this.types = $typeArray
        return $this
    }
    [object] isType_1($type) {
        return $this.hasType_1($type.getType_0())
        return $null
    }
    [object] hasType_1($type) {
        $size = $this.types.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (($this.types[$index] -eq $type)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getTypes_0() {
        return $this.types
        return $null
    }
    [object] toString_0() {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.types.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringMaker.appendint_1($this.types[$index]).append_1([CommonSeps]::getInstance_0().COMMA)
        }
        return $stringMaker.toString_0()
        return $null
    }
}


