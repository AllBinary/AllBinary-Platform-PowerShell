# Generated Code Do Not Modify
# package org.allbinary.logic.java.help

class JavaHelpUtil : JObject {
    [object] $logUtil = $null
    [object] $point = $null
    [object] $dimension = $null
    [object] $contextSensitiveHelpActionEvent = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static JavaHelpUtil() {
        [JavaHelpUtil]::instance = [JavaHelpUtil]::new().jinit_JavaHelpUtil_0()
    }

    [void] initFields_JavaHelpUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.point = [Point]::new().jinit_Point_2(0, 0)
        $this.dimension = [Dimension]::new().jinit_Dimension_2(640, 480)
        $this.contextSensitiveHelpActionEvent = [ActionEvent]::new().jinit_ActionEvent_3([JLabel]::new().jinit_JLabel_0(), [ActionEvent]::ACTION_FIRST, $null)
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [JavaHelpUtil]::instance
        return $null
    }
    [object] jinit_JavaHelpUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_JavaHelpUtil()
        return $this
    }
    [object] getHelpSet_1([string]$filePath) {
        try {
            $helpSetURI = [File]::new().jinit_File_1($filePath).toURI_0()
            $helpSetURL = $helpSetURI.toURL_0()
            return $this.getHelpSet_1($helpSetURL)
        } catch {
            $jcaughtN69021 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69021, [Exception])) {
                $e = $jcaughtN69021
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, [JavaHelpUtil]::getInstance_0(), 'set', $e)
            return $null
            } else {
                throw $jcaughtN69021
            }
        }
        return $null
    }
    [object] getHelpSet_1([object]$url) {
        try {
            return [HelpSet]::new().jinit_HelpSet_2($null, $url)
        } catch {
            $jcaughtN69312 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69312, [Exception])) {
                $e = $jcaughtN69312
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, [JavaHelpUtil]::getInstance_0(), 'set', $e)
            return $null
            } else {
                throw $jcaughtN69312
            }
        }
        return $null
    }
    [void] show_1($helpSet) {
        try {
            $helpBroker = $helpSet.createHelpBroker_0()
            $helpBroker.setLocation_1($this.point)
            $helpBroker.setSize_1($this.dimension)
            [CSH_DisplayHelpFromSource]::new().jinit_CSH_DisplayHelpFromSource_1($helpBroker).actionPerformed_1($this.contextSensitiveHelpActionEvent)
            $this.logUtil.putF_3('CSH Action', [JavaHelpUtil]::getInstance_0(), 'show')
        } catch {
            $jcaughtN69506 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69506, [Exception])) {
                $e = $jcaughtN69506
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, [JavaHelpUtil]::getInstance_0(), 'show', $e)
            } else {
                throw $jcaughtN69506
            }
        }
    }
    static [void] main_1($args_) {
        try {
            $javaHelpUtil = [JavaHelpUtil]::getInstance_0()
            $javaHelpUtil.show_1($javaHelpUtil.getHelpSet_1('G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs'))
        } catch {
            $jcaughtN69860 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69860, [Exception])) {
                $e = $jcaughtN69860
            } else {
                throw $jcaughtN69860
            }
        }
    }
}


