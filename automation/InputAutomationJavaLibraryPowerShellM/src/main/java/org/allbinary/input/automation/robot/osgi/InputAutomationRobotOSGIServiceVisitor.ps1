# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi

class InputAutomationRobotOSGIServiceVisitor : JObject {
    static [string] $jinterfaces = ' OSGIServiceVisitorInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_InputAutomationRobotOSGIServiceVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationRobotOSGIServiceVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationRobotOSGIServiceVisitor()
        return $this
    }
    [object] visit_1([object]$anyType) {
        return $this.visit_1($anyType)
        return $null
    }
    [object] visit_1([object]$osgiServiceInterface) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'visit')
            $inputAutomationRobotServiceInterface = $osgiServiceInterface
            $inputRobotInterfaceArray = $inputAutomationRobotServiceInterface.getInputRobotInterfaceArray_0()
            $index = 0
            for (; ($index -lt $inputRobotInterfaceArray.Length); $index++) {
                $this.logUtil.putF_3(('Adding: ' + $inputRobotInterfaceArray[$index].getName_0()), $this, 'visit')
                [InputRobotFactory]::getInstance_0().add_1($inputRobotInterfaceArray[$index])
            }
            return $true
        } catch {
            $jcaughtN68786 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68786, [Exception])) {
                $e = $jcaughtN68786
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'visit', $e)
            return $false
            } else {
                throw $jcaughtN68786
            }
        }
        return $null
    }
}


