# Generated Code Do Not Modify

class AppTest : JObject {

    [void] initFields_AppTest() {
    }

    [object] jinit_AppTest_0() {
        $this.jinit_JObject_0()
        $this.initFields_AppTest()
        return $this
    }
    [void] testAddition_0() {
        [Assertions]::assertEquals_2(2, [JR]::i32(1 + 1))
    }
    [void] testStringEquality_0() {
        $expected = 'Hello World!'
        $actual = 'Hello World!'
        [Assertions]::assertEquals_2($expected, $actual)
    }
    [void] testBooleanAssertions_0() {
        [Assertions]::assertTrue_1($true)
        [Assertions]::assertFalse_1($false)
    }
}


