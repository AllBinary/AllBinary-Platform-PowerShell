# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureUtil : JObject {
    [object] $logUtil = $null
    [object] $tsUtil = $null
    [object] $enumerationUtil = $null
    [object] $ON_GAME_FEATURE_CHANGE = $null
    [object] $GAME_FEATURE_CHANGED = $null
    static [object] $instance = $null

    static GameFeatureUtil() {
        [GameFeatureUtil]::instance = [GameFeatureUtil]::new().jinit_GameFeatureUtil_0()
    }

    [void] initFields_GameFeatureUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
        $this.ON_GAME_FEATURE_CHANGE = 'onGameFeatureChange'
        $this.GAME_FEATURE_CHANGED = 'Game Feature Changed: '
    }

    [object] jinit_GameFeatureUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [GameFeatureUtil]::instance
        return $null
    }
    [void] setDefault_1($choiceGroup) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $METHOD_NAME = 'setDefault'
        $SELECTED_ARRAY_RETURN = 'selectedArray_return['
        $SELECTED_SEP = '] = '
        $selectedArray_return = [bool[]]::new($choiceGroup.size_0())
        $total = $choiceGroup.getSelectedFlags_1($selectedArray_return)
        $stringBuffer.append_1('Multiple Total Choices: ')
        $stringBuffer.appendint_1($total)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
        $features = [Features]::getInstance_0()
        $index = 0
        for (; ($index -lt $selectedArray_return.Length); $index++) {
            $isSelected = $selectedArray_return[$index]
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1($SELECTED_SEP)
            $stringBuffer.appendboolean_1($isSelected)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
            $selectedChoiceLabel = $choiceGroup.getString_1($index)
            $gameFeature = [Feature]::getInstance_1($selectedChoiceLabel)
            if ($features.isDefault_1($gameFeature)) {
                $features.add_1($gameFeature)
                $choiceGroup.setSelectedIndex_2($index, $true)
            } else {
                $features.remove_1($gameFeature)
                $choiceGroup.setSelectedIndex_2($index, $false)
            }
        }
    }
    [void] updateMultiple_1($choiceGroup) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $METHOD_NAME = 'updateMultiple'
        $SELECTED_ARRAY_RETURN = 'selectedArray_return['
        $SELECTED_SEP = '] = '
        $selectedArray_return = [bool[]]::new($choiceGroup.size_0())
        $total = $choiceGroup.getSelectedFlags_1($selectedArray_return)
        $stringBuffer.append_1('Multiple Total Choices: ')
        $stringBuffer.appendint_1($total)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
        $features = [Features]::getInstance_0()
        $index = 0
        for (; ($index -lt $selectedArray_return.Length); $index++) {
            $isSelected = $selectedArray_return[$index]
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1($SELECTED_SEP)
            $stringBuffer.appendboolean_1($isSelected)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
            $selectedChoiceLabel = $choiceGroup.getString_1($index)
            $gameFeature = [Feature]::getInstance_1($selectedChoiceLabel)
            if (((-not $isSelected) -and $features.isFeature_1($gameFeature))) {
                $features.remove_1($gameFeature)
            } elseif (($isSelected -and (-not $features.isFeature_1($gameFeature)))) {
                $features.add_1($gameFeature)
            }
        }
    }
    [void] updateExclusiveForChoiceGroup_1($choiceGroup) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $METHOD_NAME = 'updateExclusive'
        $SELECTED_ARRAY_RETURN = 'selectedArray_return['
        $SELECTED_SEP = '] = '
        $selectedArray_return = [bool[]]::new($choiceGroup.size_0())
        $total = $choiceGroup.getSelectedFlags_1($selectedArray_return)
        $stringBuffer.append_1('Exclusive Total Choices: 1==')
        $stringBuffer.appendint_1($total)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
        $index = 0
        for (; ($index -lt $selectedArray_return.Length); $index++) {
            $isSelected = $selectedArray_return[$index]
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($SELECTED_ARRAY_RETURN)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1($SELECTED_SEP)
            $stringBuffer.appendboolean_1($isSelected)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
            if ($isSelected) {
                $selectedChoiceLabel = $choiceGroup.getString_1($index)
                $this.updateExclusive_1($selectedChoiceLabel)
            }
        }
    }
    [object] isExclusive_1($itemLabel) {
        $enumeration = [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0().keys_0()
        $name = $null
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $name = $this.enumerationUtil.nextElement_1($enumeration)
            if (($this.tsUtil.compareTo_2($itemLabel, $name) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [void] updateExclusive_1($selectedChoiceLabel) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().ITEM_LABEL).append_1($selectedChoiceLabel).toString_0(), $this, 'updateExclusive')
        $gameFeature = [Feature]::getInstance_1($selectedChoiceLabel)
        $hashtable = [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0()
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $basicArrayList = $null
        $anyType = $null
        $size = $objectArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $objectArray[$index]
            $basicArrayList = $hashtable.get_1($anyType)
            $this.updateExclusiveList_2($gameFeature, $basicArrayList)
        }
    }
    [void] updateExclusiveList_2($gameFeature, $list) {
        if ($list.contains_1($gameFeature)) {
            $features = [Features]::getInstance_0()
            $addIndex = $list.indexOf_1($gameFeature)
            $size = $list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                if (($addIndex -ne $index)) {
                    $features.remove_1($list.objectArray[$index])
                } else {
                    $features.add_1($list.objectArray[$index])
                }
            }
        }
    }
}


