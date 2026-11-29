# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill

class GameSkillType : JObject {
    [object] $SPELL_GAME_SKILL_TYPE = $null
    [object] $name = $null
    static [object] $MANA = $null
    static [object] $REPLENISH = $null
    static [object] $TIMED = $null
    static [object] $ATTACK = $null
    static [object] $TRANSPORT = $null

    static GameSkillType() {
        [GameSkillType]::MANA = [GameSkillType]::new().jinit_GameSkillType_1('Mana')
        [GameSkillType]::REPLENISH = [GameSkillType]::new().jinit_GameSkillType_1('Replenish')
        [GameSkillType]::TIMED = [GameSkillType]::new().jinit_GameSkillType_1('Timed')
        [GameSkillType]::ATTACK = [GameSkillType]::new().jinit_GameSkillType_1('Attack')
        [GameSkillType]::TRANSPORT = [GameSkillType]::new().jinit_GameSkillType_1('Transport')
    }

    [void] initFields_GameSkillType() {
        $this.SPELL_GAME_SKILL_TYPE = 'SpellGameSkillType: '
    }
    [object] jinit_GameSkillType_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameSkillType()
        $this.setName_1($name_l)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] toString_0() {
        return ($this.SPELL_GAME_SKILL_TYPE + $this.getName_0())
        return $null
    }
}


