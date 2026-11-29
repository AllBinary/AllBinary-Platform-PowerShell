# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransactionEntityFactory() {
        [TransactionEntityFactory]::instance = [TransactionEntityFactory]::new().jinit_TransactionEntityFactory_0()
    }

    [void] initFields_TransactionEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransactionEntityFactory]::instance
        return $null
    }
    [object] jinit_TransactionEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransactionEntityFactory()
        return $this
    }
    [object] getTransactionEntityInstance_0() {
        try {
            return [TransactionEntity]::new().jinit_TransactionEntity_0()
        } catch {
            $jcaughtN71121 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71121, [Exception])) {
                $e = $jcaughtN71121
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71121
            }
        }
        return $null
    }
}


