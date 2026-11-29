# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellType : JObject {
    [object] $types = $null

    [void] initFields_BasicPlatormGeographicMapCellType() {
    }
    static [object] createType_1($type) {
        $types_l = [BasicArrayListS]::new().jinit_BasicArrayListS_1(1)
        $types_l.add_1([SmallIntegerSingletonFactory]::getInstance_0().getAt_1($type))
        $basicPlatormGeographicMapCellType = [BasicPlatormGeographicMapCellType]::new().jinit_BasicPlatormGeographicMapCellType_1($types_l)
        return $basicPlatormGeographicMapCellType
        return $null
    }
    [object] jinit_BasicPlatormGeographicMapCellType_1($types_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicPlatormGeographicMapCellType()
        $size = $types_l.size_0()
        $typeArray = [int[]]::new($size)
        $typeAsInteger = $null
        $type = 0
        $index = 0
        for (; ($index -lt $size); $index++) {
            $typeAsInteger = ($types_l.get_1($index))
            $type = $typeAsInteger.intValue_0()
            [GeographicMapCellType]::new().jinit_GeographicMapCellType_2($type, 0)
            $typeArray[$index] = $type
        }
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
}


