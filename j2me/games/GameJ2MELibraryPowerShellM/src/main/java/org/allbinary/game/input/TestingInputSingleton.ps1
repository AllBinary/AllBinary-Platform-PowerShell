# Generated Code Do Not Modify
# package org.allbinary.game.input

class TestingInputSingleton : AllBinaryGameLayer {
    static [string] $jinterfaces = ' GameInputInterface '
    [object] $inputProcessorArray = $null
    [object] $testInputPaintable = $null
    static [object] $instance = $null

    static TestingInputSingleton() {
        [TestingInputSingleton]::instance = [TestingInputSingleton]::new().jinit_TestingInputSingleton_0()
    }

    [void] initFields_TestingInputSingleton() {
        $this.inputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.testInputPaintable = [NullPaintable]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TestingInputSingleton]::instance
        return $null
    }
    [object] jinit_TestingInputSingleton_0() {
        $this.jinit_AllBinaryGameLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [RectangleFactory]::SINGLETON, [ViewPosition]::getInstanceD_0())
        $this.initFields_TestingInputSingleton()
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
        return $this
    }
    [void] initInputProcessors_0() {
    }
    [void] initInputProcessorsForTestInput_1($aTestInputInterface) {
        $testInputInterface = $aTestInputInterface
        $this.testInputPaintable = $testInputInterface
        $this.inputProcessorArray[[Canvas]::UP] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1($testInputInterface)
        $this.inputProcessorArray[[Canvas]::DOWN] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1($testInputInterface)
        $this.inputProcessorArray[[Canvas]::LEFT] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1($testInputInterface)
        $this.inputProcessorArray[[Canvas]::RIGHT] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1($testInputInterface)
        $this.inputProcessorArray[[Canvas]::KEY_NUM7] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1($testInputInterface)
        $this.inputProcessorArray[[Canvas]::KEY_NUM9] = [TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6]::new().jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1($testInputInterface)
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
    }
    [void] processInputList_2($allbinaryLayerManager, $list) {
        $key = 0
        $gameKeyEvent = $null
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameKeyEvent = ($list.objectArray[$index])
            $key = $gameKeyEvent.getKey_0()
            $this.inputProcessorArray[$key].processEvent_2($allbinaryLayerManager, [GameKeyEvent]::NONE)
        }
    }
    [void] processInput_1($allbinaryLayerManager) {
        $this.processInputList_2($allbinaryLayerManager, $this.getGameKeyEventList_0())
        $this.getGameKeyEventList_0().clear_0()
    }
    [void] paint_1($graphics) {
        $this.testInputPaintable.paint_1($graphics)
    }
    [object] implmentsGameInputInterface_0() {
        return $true
        return $null
    }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.up_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.down_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.left_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.right_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.strafeLeft_0()
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 : GameInputProcessor {
    [object] $testInputInterface = $null

    [void] initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6() {
    }
        [object] jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1($testInputInterface_l) {
            $this.jinit_GameInputProcessor_0()
            $this.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6()
            $this.testInputInterface = $testInputInterface_l
            return $this
        }
        [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
            $this.testInputInterface.strafeRight_0()
        }
}


