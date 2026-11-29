# Generated Code Do Not Modify
# package org.allbinary.game.input

class TestInputExample : JObject {
    static [string] $jinterfaces = ' TestInputInterface '
    [object] $testValue = 0

    [void] initFields_TestInputExample() {
    }

    [object] jinit_TestInputExample_0() {
        $this.jinit_JObject_0()
        $this.initFields_TestInputExample()
        return $this
    }
    [void] up_0() {
    }
    [void] down_0() {
    }
    [void] left_0() {
        $this.testValue++
    }
    [void] right_0() {
        $this.testValue--
    }
    [void] strafeLeft_0() {
    }
    [void] strafeRight_0() {
    }
    [void] paint_1($graphics) {
    }
    [void] paintThreed_1($graphics) {
    }
}


