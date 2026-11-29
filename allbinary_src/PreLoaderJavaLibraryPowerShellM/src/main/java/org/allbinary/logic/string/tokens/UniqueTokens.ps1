# Generated Code Do Not Modify
# package org.allbinary.logic.string.tokens

class UniqueTokens : JObject {
    [object] $specialCharacters = $null

    [void] initFields_UniqueTokens() {
        $this.specialCharacters = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_UniqueTokens_0() {
        $this.jinit_JObject_0()
        $this.initFields_UniqueTokens()
        $this.specialCharacters.add_1('!')
        $this.specialCharacters.add_1('@')
        $this.specialCharacters.add_1([CommonPhoneStrings]::getInstance_0().POUND)
        $this.specialCharacters.add_1('$')
        $this.specialCharacters.add_1('%')
        $this.specialCharacters.add_1('^')
        $this.specialCharacters.add_1([CommonSeps]::getInstance_0().AMPERSAND)
        $this.specialCharacters.add_1([CommonPhoneStrings]::getInstance_0().STAR)
        $this.specialCharacters.add_1('(')
        $this.specialCharacters.add_1(')')
        $this.specialCharacters.add_1('-')
        $this.specialCharacters.add_1('_')
        $this.specialCharacters.add_1('+')
        $this.specialCharacters.add_1('=')
        $this.specialCharacters.add_1("\")
        $this.specialCharacters.add_1('|')
        $this.specialCharacters.add_1([AbPathData]::getInstance_0().EXTENSION_SEP)
        $this.specialCharacters.add_1(',')
        $this.specialCharacters.add_1('<')
        $this.specialCharacters.add_1('>')
        $this.specialCharacters.add_1('?')
        $this.specialCharacters.add_1('/')
        $this.specialCharacters.add_1('~')
        $this.specialCharacters.add_1('`')
        return $this
    }
    [object] getWhithoutDashesAndSkipNumberOnlyTokens_1($stringVector) {
        try {
            $hashSet = [HashSet]::new().jinit_HashSet_0()
            $index = 0
            $commonSeps = [CommonSeps]::getInstance_0()
            while (($index -lt $stringVector.size_0())) {
                $keywords = $stringVector.get_1($index)
                $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1($commonSeps.COMMA)
                $keywordVector = $tokenizer.getTokensFromString_2($keywords, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
                $forIndex = 0
                for (; ($forIndex -lt $keywordVector.size_0()); $forIndex++) {
                    $cleanString = $keywordVector.get_1($forIndex)
                    $cleanString = $cleanString.trim_0()
                    if (($cleanString.indexOf_1(45) -ne [JR]::i32(-1))) {
                        $cleanString = [Replace]::new().jinit_Replace_2('-', $commonSeps.SPACE).all_1($cleanString)
                    }
                    $hashSet.add_1($cleanString)
                    if (($cleanString.indexOf_1(32) -ne [JR]::i32(-1))) {
                        $spaceTokenizer = [Tokenizer]::new().jinit_Tokenizer_1($commonSeps.SPACE)
                        $subKeywordVector = $spaceTokenizer.getTokensFromString_2($cleanString, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
                        $spaceIndex = 0
                        for (; ($spaceIndex -lt $subKeywordVector.size_0()); $spaceIndex++) {
                            $subCleanString = $subKeywordVector.get_1($spaceIndex)
                            if (((-not $this.isSpecialCharacter_1($subCleanString)) -and (-not $this.numberOnly_1($subCleanString)))) {
                                $hashSet.add_1($subCleanString)
                            }
                        }
                    }
                }
                $index++
            }
            return $hashSet
        } catch {
            $jcaughtN68500 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68500, [Exception])) {
                $e = $jcaughtN68500
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68500
            }
        }
        return $null
    }
    [object] numberOnly_1($subCleaningString) {
        try {
            [JInteger]::parseInt_1($subCleaningString)
            return $true
        } catch {
            $jcaughtN69722 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69722, [NumberFormatException])) {
                $e = $jcaughtN69722
            return $false
            } else {
                throw $jcaughtN69722
            }
        }
        return $null
    }
    [object] isSpecialCharacter_1($subCleaningString) {
        $index = 0
        for (; ($index -lt $this.specialCharacters.size_0()); $index++) {
            if (($subCleaningString.compareTo_1($this.specialCharacters.get_1($index)) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
}


