# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistory : JObject {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $logUtil = $null
    [object] $booleanFactory = $null
    [object] $list = $null
    [object] $visitedList = $null
    [object] $MISSED_INFO = $null
    [object] $animation = $null
    [object] $myFontProcessor = $null
    [object] $totalVisited = 0
    [object] $halfWidth = 0
    [object] $fontHeight = 0
    [object] $RED = 0
    static [object] $NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = $null

    static GeographicMapCellHistory() {
        [GeographicMapCellHistory]::NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = [object[]]::new(0)
    }

    [void] initFields_GeographicMapCellHistory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.booleanFactory = [BooleanFactory]::getInstance_0()
        $this.MISSED_INFO = 'Missed'
        $this.animation = [TextAnimation]::new().jinit_TextAnimation_2($this.MISSED_INFO, [AnimationBehavior]::getInstance_0())
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.halfWidth = 0
        $this.fontHeight = 0
        $this.RED = [BasicColorFactory]::getInstance_0().RED.intValue_0()
    }
    [object] jinit_GeographicMapCellHistory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellHistory()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.visitedList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.init_0()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [object] getTotalVisited_0() {
        return $this.totalVisited
        return $null
    }
    [object] getTotalNotVisited_0() {
        return [JR]::i32($this.getSize_0() - $this.totalVisited)
        return $null
    }
    [object] getSize_0() {
        return $this.list.size_0()
        return $null
    }
    [void] trackAll_1($list_l) {
        $size = $list_l.size_0()
        $this.list.ensureCapacity_1($size)
        $this.visitedList.ensureCapacity_1($size)
        $geographicMapCellPosition = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $geographicMapCellPosition = $list_l.get_1($index)
            $this.track_1($geographicMapCellPosition)
        }
    }
    [void] track_1($geographicMapCellPosition) {
        if ((-not $this.list.contains_1($geographicMapCellPosition))) {
            $this.list.add_1($geographicMapCellPosition)
            $this.visitedList.add_1($this.booleanFactory.FALSE)
        }
    }
    [object] getTracked_0() {
        return $this.list
        return $null
    }
    [object] getVisited_0() {
        return $this.visitedList
        return $null
    }
    [object] getAfterIfNotLast_1($geographicMapCellPosition) {
        $localList = $this.list
        $index = $localList.indexOf_1($geographicMapCellPosition)
        if (($localList.size_0() -gt [JR]::i32($index + 1))) {
            return $localList.get_1([JR]::i32($index + 1))
        }
        return $geographicMapCellPosition
        return $null
    }
    [object] getFirstUnvisited_0() {
        $localList = $this.list
        $localVisitedList = $this.visitedList
        $size = $localVisitedList.size_0()
        $value = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $value = $this.visitedList.get_1($index)
            if (([JR]::eq($value, $this.booleanFactory.FALSE))) {
                return $localList.get_1($index)
            }
        }
        return $localList.get_1(0)
        return $null
    }
    [object] getFirstUnvisitedIndex_0() {
        $localVisitedList = $this.visitedList
        $size = $localVisitedList.size_0()
        $value = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $value = $this.visitedList.get_1($index)
            if (([JR]::eq($value, $this.booleanFactory.FALSE))) {
                return $index
            }
        }
        return 0
        return $null
    }
    [object] getInPathButNotTracked_1($pathList) {
        $inPathButNotTrackedList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $localList = $this.list
        $size = $pathList.size_0()
        $geographicMapCellPosition = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $geographicMapCellPosition = $pathList.get_1($index)
            if ((-not $localList.contains_1($geographicMapCellPosition))) {
                $inPathButNotTrackedList.add_1($geographicMapCellPosition)
            }
        }
        return $inPathButNotTrackedList
        return $null
    }
    [object] isVisited_1($geographicMapCellPosition) {
        $index = $this.list.indexOf_1($geographicMapCellPosition)
        if (($index -ne [JR]::i32(-1))) {
            $value = $this.visitedList.get_1($index)
            if (([JR]::eq($value, $this.booleanFactory.TRUE))) {
                return $true
            }
        } else {
        }
        return $false
        return $null
    }
    [object] visit_1($geographicMapCellPosition) {
        $index = $this.list.indexOf_1($geographicMapCellPosition)
        $value = $null
        if (($index -ne [JR]::i32(-1))) {
            $value = $this.visitedList.get_1($index)
            $TRUE_ = $this.booleanFactory.TRUE
            if ((-not [JR]::eq($value, $TRUE_))) {
                $this.visitedList.set_2($index, $TRUE_)
                $this.totalVisited++
                return $true
            }
        } else {
        }
        return $false
        return $null
    }
    [object] isAllVisited_0() {
        if (($this.totalVisited -eq [JR]::i32($this.getSize_0() - 1))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isAllVisited2_0() {
        if (($this.totalVisited -eq $this.getSize_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isPortionVisited_1($basicDecimal) {
        $size = $this.getSize_0()
        $numberRequired = [JR]::idiv((([int]$size -shl $basicDecimal.getScaledFactor_0())), [JR]::i32($basicDecimal.getUnscaled_0()))
        $numberNotVisited = [JR]::i32([JR]::i32($this.getSize_0() - 1) - $this.totalVisited)
        if (([JR]::i32($size - $numberNotVisited) -gt $numberRequired)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] reset_0() {
        $localVisitedList = $this.visitedList
        $localFalseBoolean = $this.booleanFactory.FALSE
        $size = $localVisitedList.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $localVisitedList.set_2($index, $localFalseBoolean)
        }
        $this.totalVisited = 0
    }
    [void] paintNotVisitedRelativeToPoint_3($graphics, $tiledLayer, $point) {
        $x = [JR]::i32($point.getX_0() - $tiledLayer.getXP_0())
        $y = [JR]::i32($point.getY_0() - $tiledLayer.getYP_0())
        if (($this.halfWidth -eq 0)) {
            $this.halfWidth = (([int]$graphics.getFont_0().stringWidth_1($this.MISSED_INFO) -shr 1))
        }
        $height = [JR]::imul(2, $this.fontHeight)
        $this.animation.paintXY_3($graphics, [JR]::i32($x + $this.halfWidth), [JR]::i32($y + ($height)))
    }
    [void] paintNotVisited_2($graphics, $geographicMapInterface) {
        try {
            $this.myFontProcessor.process_1($graphics)
            $graphics.setColor_1($this.RED)
            $localVisitedList = $this.visitedList
            $size = $localVisitedList.size_0()
            $geographicMapCellPosition = $null
            $isCellVisitedBoolean = $null
            $index = $size
            for (; ((--$index) -ge 0); ) {
                $geographicMapCellPosition = $this.list.get_1($index)
                $isCellVisitedBoolean = $localVisitedList.get_1($index)
                if ((-not $isCellVisitedBoolean.booleanValue_0())) {
                    $this.paintNotVisitedRelativeToPoint_3($graphics, $geographicMapInterface.getAllBinaryTiledLayer_0(), $geographicMapCellPosition.getPoint_0())
                }
            }
        } catch {
            $jcaughtN78077 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78077, [Exception])) {
                $e = $jcaughtN78077
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'paintNotVisited', $e)
            } else {
                throw $jcaughtN78077
            }
        }
    }
    [void] init_0() {
        $this.list.clear_0()
        $this.visitedList.clear_0()
        $this.totalVisited = 0
    }
}


