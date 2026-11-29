# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class LimitCommandsVisitor : Visitor {
    [object] $isNotSmallDisplay = $false

    [void] initFields_LimitCommandsVisitor() {
    }
    [object] jinit_LimitCommandsVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_LimitCommandsVisitor()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.isNotSmallDisplay = ((($displayInfo.isPortrait_0() -and ($displayInfo.getLastHeight_0() -gt [ScreenInfo]::getInstance_0().SMALL_WIDTH))) -or (((-not $displayInfo.isPortrait_0()) -and ($displayInfo.getLastHeight_0() -gt [ScreenInfo]::getInstance_0().SMALL_HEIGHT))))
        return $this
    }
    [object] visit_1($anyType) {
        $command = $anyType
        $booleanFactory = [BooleanFactory]::getInstance_0()
        if (((($this.isNotSmallDisplay -or ($command.getPriority_0() -eq 1)) -or ([JR]::eq($command, [GameCommandsFactory]::getInstance_0().EXIT_COMMAND))) -or ([JR]::eq($command, [GameCommandsFactory]::getInstance_0().EXIT_WITHOUT_PROGRESS_COMMAND)))) {
            return $booleanFactory.TRUE
        } else {
            return $booleanFactory.FALSE
        }
        return $null
    }
}


