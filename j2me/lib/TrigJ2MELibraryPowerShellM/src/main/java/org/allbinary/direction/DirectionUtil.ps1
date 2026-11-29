# Generated Code Do Not Modify
# package org.allbinary.direction

class DirectionUtil : JObject {
    [object] $directionArray = $null
    [object] $directionArray2 = $null
    static [object] $instance = $null

    static DirectionUtil() {
        [DirectionUtil]::instance = [DirectionUtil]::new().jinit_DirectionUtil_0()
    }

    [void] initFields_DirectionUtil() {
        $this.directionArray = [object[]]::new(10)
        $this.directionArray2 = [object[]]::new(10)
    }
    static [object] getInstance_0() {
        return [DirectionUtil]::instance
        return $null
    }
    [object] jinit_DirectionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DirectionUtil()
        $angleFactory = [AngleFactory]::getInstance_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        $this.directionArray[$directionFactory.LEFT.getValue_0()] = $angleFactory.LEFT
        $this.directionArray[$directionFactory.RIGHT.getValue_0()] = $angleFactory.RIGHT
        $this.directionArray[$directionFactory.UP.getValue_0()] = $angleFactory.UP
        $this.directionArray[$directionFactory.DOWN.getValue_0()] = $angleFactory.DOWN
        $this.directionArray2[$directionFactory.LEFT.getValue_0()] = $angleFactory.LEFT
        $this.directionArray2[$directionFactory.RIGHT.getValue_0()] = $angleFactory.RIGHT
        $this.directionArray2[$directionFactory.UP.getValue_0()] = $angleFactory.UP
        $this.directionArray2[$directionFactory.DOWN.getValue_0()] = $angleFactory.DOWN
        return $this
    }
    [object] getAngle_1($direction) {
        return $this.directionArray2[$direction.getValue_0()]
        return $null
    }
    [object] getFrameAngle_1($direction) {
        return $this.directionArray[$direction.getValue_0()]
        return $null
    }
}


