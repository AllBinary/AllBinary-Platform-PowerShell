# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic

class PlayerGameNotificationHud : GameNotificationHud {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $gameTickTimeDelayHelper = $null
    [object] $EMPTY_STRING = $null
    [object] $displayInfo = $null
    [object] $timeDelayHelper = $null
    [object] $circularIndexUtil = $null
    [object] $gameNotification = $null
    [object] $permanentGameNotification = $null
    [object] $setAndRemoveProcessor = $null
    [object] $nextUnremoveableProcessor = $null
    [object] $processor = $null
    [object] $PERMANENT_GAME_NOTIFICATION = $null
    [object] $lastString = $null
    [object] $string = $null
    [object] $point = $null
    [object] $width = 0

    [void] initFields_PlayerGameNotificationHud() {
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.gameNotification = [GameNotification]::new().jinit_GameNotification_0()
        $this.permanentGameNotification = [GameNotification]::new().jinit_GameNotification_0()
        $this.setAndRemoveProcessor = [SetAndRemoveProcessor]::new().jinit_SetAndRemoveProcessor_1($this)
        $this.nextUnremoveableProcessor = [NextUnremoveableProcessor]::new().jinit_NextUnremoveableProcessor_1($this)
        $this.processor = [Processor]::getInstance_0()
        $this.PERMANENT_GAME_NOTIFICATION = 'Permanent Game Notification: '
        $this.lastString = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.string = $this.EMPTY_STRING
        $this.point = [CustomGPoint]::NULL_CUSTOM_POINT
    }
    [object] jinit_PlayerGameNotificationHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l) {
        $this.jinit_GameNotificationHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l)
        $this.initFields_PlayerGameNotificationHud()
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1(0)
        $gameNotificationEventHandler = [GameNotificationEventHandler]::getInstance_0()
        $gameNotificationEventHandler.removeAllListeners_0()
        $gameNotificationEventHandler.addListenerInterface_1($this)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        try {
            ([GameNotificationHud]$this).updateMeasurement_1($graphics)
            $font = $graphics.getFont_0()
            $this.width = $font.stringWidth_1($this.string)
            $this.processor.process_0()
            $this.processor = [Processor]::getInstance_0()
        } catch {
            $jcaughtN71386 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71386, [Exception])) {
                $e = $jcaughtN71386
            $logUtil_l = [LogUtil]::getInstance_0()
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $logUtil_l.put_4($commonStrings_l.EXCEPTION, $this, $commonStrings_l.UPDATE, $e)
            } else {
                throw $jcaughtN71386
            }
        }
    }
    [object] getPoint_2($x_l, $y_l) {
        $this.point = [CustomGPoint]::getInstance3_2(0, 0)
        $this.point.setX_1($x_l)
        $this.point.setY_1($y_l)
        return $this.point
        return $null
    }
    [void] add_4($string_l, $seconds, $basicColor_l, $permanent) {
        if ($permanent.booleanValue_0()) {
            if ((-not [JR]::eq($this.lastString, $string_l))) {
                $this.lastString = $string_l
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.PERMANENT_GAME_NOTIFICATION).append_1($string_l).toString_0(), $this, $this.commonStrings.ADD)
            }
            $this.permanentGameNotification.add_3($string_l, $seconds, $basicColor_l)
            $this.circularIndexUtil.setSize_1($this.permanentGameNotification.getSize_0())
        } else {
            $this.gameNotification.add_3($string_l, $seconds, $basicColor_l)
        }
    }
    [void] processTick_0() {
        if ($this.timeDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            $gameAdState = [GameAdStateFactory]::getInstance_0().getCurrentInstance_0()
            if ($gameAdState.isShowingAtLocation_1($this.getLocation_0())) {
                $this.offsetY = [JR]::i32(-54)
            } else {
                $this.offsetY = 0
            }
            if (($this.gameNotification.getSize_0() -gt 0)) {
                $this.setAndRemove_0()
            } elseif (($this.permanentGameNotification.getSize_0() -gt 0)) {
                $this.setNextUnremoveable_0()
            } else {
                $this.string = $this.EMPTY_STRING
            }
        }
    }
    [void] setAndRemove_0() {
        $this.string = $this.gameNotification.stringList.removeAt_1(0)
        $this.processor = $this.setAndRemoveProcessor
    }
    [void] setAndRemoveProcess_0() {
        $this.setX_1(([int]([JR]::i32($this.displayInfo.getLastWidth_0() - $this.width)) -shr 1))
        $this.point.setX_1($this.getX_0())
        $this.point.setY_1($this.getY_0())
        $time = $this.gameNotification.timeList.removeAt_1(0)
        $iTime = [JR]::imul($time.intValue_0(), 1000)
        if (($iTime -eq 0)) {
            $iTime = 500
        }
        $this.timeDelayHelper.delay = $iTime
        $this.setBasicColorP_1($this.gameNotification.colorList.removeAt_1(0))
    }
    [void] setNextUnremoveable_0() {
        $index = $this.circularIndexUtil.getIndex_0()
        $this.string = $this.permanentGameNotification.stringList.objectArray[$index]
        $this.processor = $this.nextUnremoveableProcessor
    }
    [void] setNextUnremoveableProcess_0() {
        $index = $this.circularIndexUtil.getIndex_0()
        $this.setX_1(([int]([JR]::i32($this.displayInfo.getLastWidth_0() - $this.width)) -shr 1))
        $this.point.setX_1($this.getX_0())
        $this.point.setY_1($this.getY_0())
        $time = $this.permanentGameNotification.timeList.objectArray[$index]
        $this.timeDelayHelper.delay = [JR]::imul($time.intValue_0(), 1000)
        $this.setBasicColorP_1($this.permanentGameNotification.colorList.objectArray[$index])
        $this.circularIndexUtil.next_0()
    }
    [void] clear_0() {
        $this.gameNotification.clear_0()
        $this.permanentGameNotification.clear_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        ([GameNotificationHud]$this).paintString_2($graphics, $this.string)
    }
}


