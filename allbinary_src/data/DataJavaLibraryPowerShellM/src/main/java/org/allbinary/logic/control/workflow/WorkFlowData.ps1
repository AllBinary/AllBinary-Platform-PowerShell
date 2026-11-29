# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class WorkFlowData : JObject {
    [object] $WORKFLOWS = $null
    [object] $WORKFLOW = $null
    [object] $NAME = $null
    [object] $DATA = $null
    static [object] $instance = $null

    static WorkFlowData() {
        [WorkFlowData]::instance = [WorkFlowData]::new().jinit_WorkFlowData_0()
    }

    [void] initFields_WorkFlowData() {
        $this.WORKFLOWS = 'WORKFLOWS'
        $this.WORKFLOW = 'WORKFLOW'
        $this.NAME = 'WORKFLOW_NAME'
        $this.DATA = 'WORKFLOW_DATA'
    }
    static [object] getInstance_0() {
        return [WorkFlowData]::instance
        return $null
    }
    [object] jinit_WorkFlowData_0() {
        $this.jinit_JObject_0()
        $this.initFields_WorkFlowData()
        return $this
    }
}


