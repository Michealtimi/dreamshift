package dev.taskdesk.mobile.ui

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

/** WhatsApp's number rule (web/WhatsApp.tsx waNumber): the own-number check of the guided steps compares these. */
class WaNumberTest {
    @Test fun numbers() {
        assertEquals("15550100", waNumber("+1 555 0100"))
        assertEquals("15550100", waNumber("001 555 0100"))
        assertEquals("15550100", waNumber("(+1) 555-0100"))
        assertEquals("447700900123", waNumber("+44 07700 900123")) // private-scan: allow Ofcom's number for fiction
        assertEquals("491700000000", waNumber("+49 (0) 170 0000000")) // private-scan: allow made-up number
        assertEquals("390600000000", waNumber("+39 06 0000 0000")) // private-scan: allow made-up number
        assertNull(waNumber("0555 0100"))
        assertNull(waNumber("12345"))
        assertNull(waNumber(""))
    }
}
