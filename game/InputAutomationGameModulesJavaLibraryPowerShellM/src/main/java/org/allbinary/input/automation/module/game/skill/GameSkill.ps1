# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill

class GameSkill : JObject {
    [object] $gameSkillType = $null
    [object] $extra = $null
    [object] $time = 0
    [object] $vector = $null
    [object] $GAME_SKILL_LABEL = $null
    [object] $EXTRA_LABEL = $null
    [object] $TIME_LABEL = $null
    static [object] $hashMap = $null

    static GameSkill() {
        [GameSkill]::hashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }

    [void] initFields_GameSkill() {
        $this.GAME_SKILL_LABEL = 'GameSkill: '
        $this.EXTRA_LABEL = 'Extra: '
        $this.TIME_LABEL = 'Time: '
    }
    [object] jinit_GameSkill_3($gameSkillType_l, $extra_l, $time_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameSkill()
        $this.setGameSkillType_1($gameSkillType_l)
        $this.setExtra_1($extra_l)
        $this.setTime_1($time_l)
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        [GameSkill]::hashMap.put_2([StringMaker]::new().jinit_StringMaker_0().append_1($this.getGameSkillType_0().getName_0()).append_1([CommonSeps]::getInstance_0().SPACE).append_1($extra_l).toString_0(), $this)
        return $this
    }
    [object] getGameSkillType_0() {
        return $this.gameSkillType
        return $null
    }
    [void] setGameSkillType_1($gameSkillType_l) {
        $this.gameSkillType = $gameSkillType_l
    }
    [object] getExtra_0() {
        return $this.extra
        return $null
    }
    [void] setExtra_1($extra_l) {
        $this.extra = $extra_l
    }
    [object] getTime_0() {
        return $this.time
        return $null
    }
    [void] setTime_1($time_l) {
        $this.time = $time_l
    }
    [void] addProperty_1($gameSkillPropertyInterface) {
        $this.vector.add_1($gameSkillPropertyInterface)
    }
    [object] getProperties_0() {
        return $this.vector
        return $null
    }
    static [object] getInstance_2($gameSkillType_l, $extra_l) {
        return [GameSkill]::hashMap.get_1([StringMaker]::new().jinit_StringMaker_0().append_1($gameSkillType_l.getName_0()).append_1([CommonSeps]::getInstance_0().SPACE).append_1($extra_l).toString_0())
        return $null
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.GAME_SKILL_LABEL)
        $stringBuffer.append_1($this.getGameSkillType_0().toString_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($this.EXTRA_LABEL)
        $stringBuffer.append_1($this.getExtra_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($this.TIME_LABEL)
        $stringBuffer.appendlong_1([long]($this.getTime_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


