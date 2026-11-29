# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class TimeIntervalActionScriptCondition : BasicProfileActionScriptCondition {
    static [string] $jinterfaces = ' TimeIntervalActionScriptConditionInterface '
    [object] $logUtil = $null
    [object] $timeIntervalActionScriptConditionJPanel = $null
    [object] $timeHelper = $null
    static [object] $NAME = 'Time Interval'

    [void] initFields_TimeIntervalActionScriptCondition() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TimeIntervalActionScriptCondition_1($node) {
        $this.jinit_BasicProfileActionScriptCondition_2([TimeIntervalActionScriptCondition]::NAME, $node)
        $this.initFields_TimeIntervalActionScriptCondition()
        $actionNode = [DomSearchHelper]::getNode_2([TimeIntervalActionScriptConditionData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if (($childNode.getNodeName_0().compareTo_1([TimeIntervalActionScriptConditionData]::TIME) -eq 0)) {
                    $interval = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setTimeDelayHelper_1([TimeDelayHelper]::new().jinit_TimeDelayHelper_1([JInteger]::valueOf_1($interval)))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Time Interval Action Script Condition Unknown Node'))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Time Interval Action Script Condition Node Null'))
        }
        $this.init_0()
        return $this
    }
    [object] jinit_TimeIntervalActionScriptCondition_0() {
        $this.jinit_BasicProfileActionScriptCondition_1([TimeIntervalActionScriptCondition]::NAME)
        $this.initFields_TimeIntervalActionScriptCondition()
        $this.setTimeDelayHelper_1([TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0))
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.timeIntervalActionScriptConditionJPanel = [TimeIntervalActionScriptConditionJPanel]::new().jinit_TimeIntervalActionScriptConditionJPanel_1($this)
    }
    [void] showDialog_0() {
        $this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog_0().setVisible_1($true)
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([TimeIntervalActionScriptConditionData]::TIME, [JInteger]::toString_1($this.timeHelper.delay))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptCondition]$this).toXmlNode_1($document)
        $node.appendChild_1([ModDomHelper]::createNodeWithValueNodes_3($document, [TimeIntervalActionScriptConditionData]::NAME, $this.toHashMap_0()))
        return $node
        return $null
    }
    [void] log_0() {
        $this.logUtil.putF_3(('Time Interval: ' + [JR]::str($this.timeHelper.delay)), $this, 'log')
    }
    [object] getTimeDelayHelper_0() {
        return $this.timeHelper
        return $null
    }
    [void] setTimeDelayHelper_1($timeHelper_l) {
        $this.timeHelper = $timeHelper_l
    }
    [object] shouldProcess_1($frame) {
        $timeHelper_l = $this.getTimeDelayHelper_0()
        if ($timeHelper_l.isTimeTNT_0()) {
            $timeHelper_l.setStartTimeTNT_0()
            return ([BasicProfileActionScriptCondition]$this).shouldProcess_1($frame)
        }
        return $false
        return $null
    }
}


