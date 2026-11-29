# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapDirectionUtil : JObject {
    [object] $MESSAGE = $null
    [object] $ERROR = $null
    [object] $EQUAL = $null
    static [object] $instance = $null

    static GeographicMapDirectionUtil() {
        [GeographicMapDirectionUtil]::instance = [GeographicMapDirectionUtil]::new().jinit_GeographicMapDirectionUtil_0()
    }

    [void] initFields_GeographicMapDirectionUtil() {
        $this.MESSAGE = 'Cell Position should have been cached!!!'
        $this.ERROR = 'Error: '
        $this.EQUAL = ' == '
    }
    static [object] getInstance_0() {
        return [GeographicMapDirectionUtil]::instance
        return $null
    }
    [object] jinit_GeographicMapDirectionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapDirectionUtil()
        return $this
    }
    [object] getDirectionFromCellPositionToAdjacentCellPosition_2($fromGeographicMapCellPosition, $toGeographicMapCellPosition) {
        $fromColumn = $fromGeographicMapCellPosition.getColumn_0()
        $fromRow = $fromGeographicMapCellPosition.getRow_0()
        $goColumn = $toGeographicMapCellPosition.getColumn_0()
        $goRow = $toGeographicMapCellPosition.getRow_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (([JR]::i32($fromColumn - 1) -eq $goColumn)) {
            return $directionFactory.LEFT
        } elseif (([JR]::i32($fromColumn + 1) -eq $goColumn)) {
            return $directionFactory.RIGHT
        } elseif (([JR]::i32($fromRow - 1) -eq $goRow)) {
            return $directionFactory.UP
        } elseif (([JR]::i32($fromRow + 1) -eq $goRow)) {
            return $directionFactory.DOWN
        } elseif (([JR]::eq($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.NO_DIRECTION
        } elseif ((($fromRow -eq $goRow) -and ($fromColumn -eq $goColumn))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.MESSAGE))
        }
        return $directionFactory.NOT_BORDERED_WITH
        return $null
    }
    [object] getEightDirectionFromCellPositionToAdjacentCellPosition_2($fromGeographicMapCellPosition, $toGeographicMapCellPosition) {
        $fromColumn = $fromGeographicMapCellPosition.getColumn_0()
        $fromRow = $fromGeographicMapCellPosition.getRow_0()
        $goColumn = $toGeographicMapCellPosition.getColumn_0()
        $goRow = $toGeographicMapCellPosition.getRow_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (($fromRow -eq $goRow)) {
            if (([JR]::i32($fromColumn - 1) -eq $goColumn)) {
                return $directionFactory.LEFT
            } elseif (([JR]::i32($fromColumn + 1) -eq $goColumn)) {
                return $directionFactory.RIGHT
            }
        } elseif (([JR]::i32($fromRow - 1) -eq $goRow)) {
            if (($fromColumn -eq $goColumn)) {
                return $directionFactory.UP
            }
            if (([JR]::i32($fromColumn - 1) -eq $goColumn)) {
                return $directionFactory.UP_LEFT
            } elseif (([JR]::i32($fromColumn + 1) -eq $goColumn)) {
                return $directionFactory.UP_RIGHT
            }
        } elseif (([JR]::i32($fromRow + 1) -eq $goRow)) {
            if (($fromColumn -eq $goColumn)) {
                return $directionFactory.DOWN
            }
            if (([JR]::i32($fromColumn - 1) -eq $goColumn)) {
                return $directionFactory.DOWN_LEFT
            } elseif (([JR]::i32($fromColumn + 1) -eq $goColumn)) {
                return $directionFactory.DOWN_RIGHT
            }
        } elseif (([JR]::eq($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.NO_DIRECTION
        } elseif ((($fromRow -eq $goRow) -and ($fromColumn -eq $goColumn))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.MESSAGE))
        }
        return $directionFactory.NOT_BORDERED_WITH
        return $null
    }
    [object] getDirectionFromCellPositionToCellPosition_2($fromGeographicMapCellPosition, $toGeographicMapCellPosition) {
        $fromColumn = $fromGeographicMapCellPosition.getColumn_0()
        $fromRow = $fromGeographicMapCellPosition.getRow_0()
        $goColumn = $toGeographicMapCellPosition.getColumn_0()
        $goRow = $toGeographicMapCellPosition.getRow_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (($fromColumn -gt $goColumn)) {
            return $directionFactory.LEFT
        } elseif (($fromColumn -lt $goColumn)) {
            return $directionFactory.RIGHT
        } elseif (($fromRow -gt $goRow)) {
            return $directionFactory.UP
        } elseif (($fromRow -lt $goRow)) {
            return $directionFactory.DOWN
        }
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $string = $stringMaker.append_1([CellPosition]::toStringCellPosition_1($fromGeographicMapCellPosition)).append_1(' == ').append_1([CellPosition]::toStringCellPosition_1($toGeographicMapCellPosition)).toString_0()
        $stringMaker.delete_2(0, $stringMaker.length_0())
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringMaker.append_1('Error: ').append_1($string).toString_0()))
        return $null
    }
    [object] getEightDirectionFromCellPositionToCellPosition_2($fromGeographicMapCellPosition, $toGeographicMapCellPosition) {
        $fromColumn = $fromGeographicMapCellPosition.getColumn_0()
        $fromRow = $fromGeographicMapCellPosition.getRow_0()
        $goColumn = $toGeographicMapCellPosition.getColumn_0()
        $goRow = $toGeographicMapCellPosition.getRow_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (([JR]::eq($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.NO_DIRECTION
        } elseif (($fromRow -eq $goRow)) {
            if (($fromColumn -gt $goColumn)) {
                return $directionFactory.LEFT
            } elseif (($fromColumn -lt $goColumn)) {
                return $directionFactory.RIGHT
            }
        } elseif (($fromRow -gt $goRow)) {
            if (($fromColumn -gt $goColumn)) {
                return $directionFactory.UP_LEFT
            } elseif (($fromColumn -lt $goColumn)) {
                return $directionFactory.UP_RIGHT
            } elseif (($fromColumn -eq $goColumn)) {
                return $directionFactory.UP
            }
        } elseif (($fromRow -lt $goRow)) {
            if (($fromColumn -gt $goColumn)) {
                return $directionFactory.DOWN_LEFT
            } elseif (($fromColumn -lt $goColumn)) {
                return $directionFactory.DOWN_RIGHT
            } elseif (($fromColumn -eq $goColumn)) {
                return $directionFactory.DOWN
            }
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.ERROR)
        $stringBuffer.append_1([CellPosition]::toStringCellPosition_1($fromGeographicMapCellPosition))
        $stringBuffer.append_1($this.EQUAL)
        $stringBuffer.append_1([CellPosition]::toStringCellPosition_1($toGeographicMapCellPosition))
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
        return $null
    }
}


