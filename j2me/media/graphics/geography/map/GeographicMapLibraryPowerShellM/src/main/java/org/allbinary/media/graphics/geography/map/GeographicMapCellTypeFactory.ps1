# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellTypeFactory : JObject {
    [object] $logUtil = $null
    [object] $geographicMapCellTypeArray = $null
    static [object] $instance = $null

    static GeographicMapCellTypeFactory() {
        [GeographicMapCellTypeFactory]::instance = [GeographicMapCellTypeFactory]::new().jinit_GeographicMapCellTypeFactory_0()
    }

    [void] initFields_GeographicMapCellTypeFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.geographicMapCellTypeArray = [object[]]::new(512)
    }

    [object] jinit_GeographicMapCellTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GeographicMapCellTypeFactory]::instance
        return $null
    }
    [object] get_1($type) {
        return $this.geographicMapCellTypeArray[$type]
        return $null
    }
    [object] getGeographicMapCellTypeArray_0() {
        return $this.geographicMapCellTypeArray
        return $null
    }
    [object] getStartType_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getEndType_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getEmptyType_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isPath_1($cellType) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


