# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class TransactionResult : JObject {
    static [string] $jinterfaces = ' TransactionResultInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $keyValuePairs = $null
    [object] $result = $null

    [void] initFields_TransactionResult() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TransactionResult_1([string]$result_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransactionResult()
        try {
            $this.result = $result_l
            $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1([CommonSeps]::getInstance_0().AMPERSAND)
            $tokens = $tokenizer.getTokensFromString_2($result_l, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
            $tokenizer2 = [Tokenizer]::new().jinit_Tokenizer_1([CommonSeps]::getInstance_0().EQUALS)
            $hashtable = $tokenizer2.getTokens_1($tokens)
            $this.keyValuePairs.putAll_1($hashtable)
        } catch {
            $jcaughtN69573 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69573, [Exception])) {
                $e = $jcaughtN69573
            $exceptionMessage = 'TransactionResult Constructor Failed'
            $this.logUtil.putF_3($exceptionMessage, $this, $this.commonStrings.CONSTRUCTOR)
            } else {
                throw $jcaughtN69573
            }
        }
        return $this
    }
    [object] jinit_TransactionResult_1([object]$keyValuePairs_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransactionResult()
        $keyValuePairs_l = $keyValuePairs_l
        $this.result = 'Needs to have the hashmap converted to string for other constructor'
        return $this
    }
    [object] toString_0() {
        return $this.result
        return $null
    }
    [object] toHashMap_0() {
        return $this.keyValuePairs
        return $null
    }
    [object] getAllPossibleKeys_0() {
        $paymentTransactionKeysFactory = [PaymentTransactionKeysFactory]::getInstance_0()
        $verisignResponseKeys = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.RESULT.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.PNREF.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.RESPMSG.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.AUTHCODE.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.AVSADDR.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.AVSZIP.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.ORIGRESULT.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.STATUS.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.FRAUDCODE.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.FRAUDMSG.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.ERRCODE.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.SCORE.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.REASON1.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.REASON2.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.REASON3.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION1.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION2.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION3.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION4.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION5.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION6.toString_0())
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.EXCEPTION7.toString_0())
        return $verisignResponseKeys
        return $null
    }
    [object] getValues_0() {
        $keyVector = $this.getAllPossibleKeys_0()
        $valueVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $keyVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $key = $keyVector.get_1($i)
            if ($this.keyValuePairs.containsKey_1($key)) {
                $valueVector.add_1($this.keyValuePairs.get_1($key))
            } else {
                $stringUtil = [StringUtil]::getInstance_0()
                $valueVector.add_1($stringUtil.EMPTY_STRING)
            }
        }
        return $valueVector
        return $null
    }
    [object] getPnRef_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().PNREF.toString_0())
        return $null
    }
    [object] getRespMsg_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().RESPMSG.toString_0())
        return $null
    }
    [object] getResult_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().RESULT.toString_0())
        return $null
    }
    [object] getScore_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().SCORE.toString_0())
        return $null
    }
    [object] getStatus_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().STATUS.toString_0())
        return $null
    }
    [object] getFraudCode_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().FRAUDCODE.toString_0())
        return $null
    }
    [object] getFraudMsg_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().FRAUDMSG.toString_0())
        return $null
    }
    [object] getOrigResult_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().ORIGRESULT.toString_0())
        return $null
    }
    [object] getAvsAddr_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().AVSADDR.toString_0())
        return $null
    }
    [object] getAvsZip_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().AVSZIP.toString_0())
        return $null
    }
    [object] getErrCode_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().ERRCODE.toString_0())
        return $null
    }
    [object] getException1_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION1.toString_0())
        return $null
    }
    [object] getException2_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION2.toString_0())
        return $null
    }
    [object] getException3_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION3.toString_0())
        return $null
    }
    [object] getException4_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION4.toString_0())
        return $null
    }
    [object] getException5_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION5.toString_0())
        return $null
    }
    [object] getException6_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION6.toString_0())
        return $null
    }
    [object] getException7_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().EXCEPTION7.toString_0())
        return $null
    }
    [object] getReason1_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().REASON1.toString_0())
        return $null
    }
    [object] getReason2_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().REASON2.toString_0())
        return $null
    }
    [object] getReason3_0() {
        return $this.keyValuePairs.get_1([PaymentTransactionKeysFactory]::getInstance_0().REASON3.toString_0())
        return $null
    }
}


