# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadPoolStrings : JObject {
    [object] $ADD_TASK = $null
    [object] $START_TASK = $null
    [object] $COMPLETE_TASK = $null
    static [object] $instance = $null

    static ThreadPoolStrings() {
        [ThreadPoolStrings]::instance = [ThreadPoolStrings]::new().jinit_ThreadPoolStrings_0()
    }

    [void] initFields_ThreadPoolStrings() {
        $this.ADD_TASK = 'addTask'
        $this.START_TASK = 'Started Task: '
        $this.COMPLETE_TASK = 'Completed Task: '
    }

    [object] jinit_ThreadPoolStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThreadPoolStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [ThreadPoolStrings]::instance
        return $null
    }
}


