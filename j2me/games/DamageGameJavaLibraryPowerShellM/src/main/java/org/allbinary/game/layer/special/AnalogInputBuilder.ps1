# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class AnalogInputBuilder : JObject {
    static [object] $instance = $null

    static AnalogInputBuilder() {
        [AnalogInputBuilder]::instance = [AnalogInputBuilder]::new().jinit_AnalogInputBuilder_0()
    }

    [void] initFields_AnalogInputBuilder() {
    }

    [object] jinit_AnalogInputBuilder_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnalogInputBuilder()
        return $this
    }
    static [object] getInstance_0() {
        return [AnalogInputBuilder]::instance
        return $null
    }
    [void] disable_2($inputProcessorArray, $collidableDestroyableDamageableLayer) {
        $inputProcessorArray[[Canvas]::UP] = [SpecialUpGameInputProcessor]::new().jinit_SpecialUpGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::DOWN] = [SpecialDownGameInputProcessor]::new().jinit_SpecialDownGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::RIGHT] = [SpecialRightGameInputProcessor]::new().jinit_SpecialRightGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::LEFT] = [SpecialLeftGameInputProcessor]::new().jinit_SpecialLeftGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::KEY_NUM0] = [Special1GameInputProcessor]::new().jinit_Special1GameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::KEY_NUM5] = [Special3GameInputProcessor]::new().jinit_Special3GameInputProcessor_1($collidableDestroyableDamageableLayer)
    }
    [void] enable_2($inputProcessorArray, $collidableDestroyableDamageableLayer) {
        $inputProcessorArray[[Canvas]::UP] = [SpecialAnalogUpGameInputProcessor]::new().jinit_SpecialAnalogUpGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::DOWN] = [SpecialAnalogDownGameInputProcessor]::new().jinit_SpecialAnalogDownGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::RIGHT] = [SpecialAnalogRightGameInputProcessor]::new().jinit_SpecialAnalogRightGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::LEFT] = [SpecialAnalogLeftGameInputProcessor]::new().jinit_SpecialAnalogLeftGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::KEY_NUM0] = [SpecialAnalogLeftTriggerGameInputProcessor]::new().jinit_SpecialAnalogLeftTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer)
        $inputProcessorArray[[Canvas]::KEY_NUM5] = [SpecialAnalogRightTriggerGameInputProcessor]::new().jinit_SpecialAnalogRightTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer)
    }
}


