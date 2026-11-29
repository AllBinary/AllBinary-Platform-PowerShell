# Generated Code Do Not Modify
# package org.allbinary.time

class TimeTypeTest : JObject {

    [void] initFields_TimeTypeTest() {
    }

    [object] jinit_TimeTypeTest_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimeTypeTest()
        return $this
    }
    static [object] millisForHourLocal_1($hour) {
        $cal = [Calendar]::getInstance_0()
        $cal.set_2([Calendar]::HOUR_OF_DAY, $hour)
        $cal.set_2([Calendar]::MINUTE, 0)
        $cal.set_2([Calendar]::SECOND, 0)
        $cal.set_2([Calendar]::MILLISECOND, 0)
        return $cal.getTimeInMillis_0()
        return $null
    }
    [void] isNight_returnsTrue_for_hours_less_than_6_0() {
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] isNight_returnsTrue_for_hours_greater_than_18_0() {
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] isNight_returnsFalse_for_boundary_hours_6_and_18_0() {
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] getNightOrDay_returns_expected_label_0() {
        $nightUtil = [TimeTypeTest_TestableTimeTypeUtil]::new().jinit_TimeTypeTest_TestableTimeTypeUtil_1(0)
        [Assertions]::assertEquals_2($nightUtil.NIGHT, $nightUtil.getNightOrDay_0())
        $dayUtil = [TimeTypeTest_TestableTimeTypeUtil]::new().jinit_TimeTypeTest_TestableTimeTypeUtil_1(12)
        [Assertions]::assertEquals_2($dayUtil.DAY, $dayUtil.getNightOrDay_0())
    }
    [void] getHourOfDay_long_converts_epoch_to_local_hour_0() {
        $util = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] isNight_long_expected_ranges_0() {
        $util = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
        <# Otherwise - statement - ForEachStmt #>
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] getNightOrDay_long_consistency_0() {
        $util = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
        $nightMillis = [TimeTypeTest]::millisForHourLocal_1(0)
        $dayMillis = [TimeTypeTest]::millisForHourLocal_1(12)
        [Assertions]::assertEquals_2($util.NIGHT, $util.getNightOrDay_1($nightMillis))
        [Assertions]::assertEquals_2($util.DAY, $util.getNightOrDay_1($dayMillis))
    }
    [void] boundaries_day_for_long_based_api_0() {
        $util = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
        <# Otherwise - statement - ForEachStmt #>
    }
    [void] constants_accessible_and_stable_0() {
        $util = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
        [Assertions]::assertEquals_2('Night', $util.NIGHT)
        [Assertions]::assertEquals_2('Day', $util.DAY)
    }
    [void] getInstance_returns_same_singleton_0() {
        $a = [TimeTypeUtil]::getInstance_0()
        $b = [TimeTypeUtil]::getInstance_0()
        [Assertions]::assertSame_2($a, $b)
    }
}

class TimeTypeTest_TestableTimeTypeUtil : TimeTypeUtil {
    [object] $hour = 0

    [void] initFields_TimeTypeTest_TestableTimeTypeUtil() {
    }
        [object] jinit_TimeTypeTest_TestableTimeTypeUtil_1($hour_l) {
            $this.jinit_TimeTypeUtil_0()
            $this.initFields_TimeTypeTest_TestableTimeTypeUtil()
            $this.hour = $hour_l
            return $this
        }
        [object] getHourOfDay_0() {
            return $this.hour
            return $null
        }
}


