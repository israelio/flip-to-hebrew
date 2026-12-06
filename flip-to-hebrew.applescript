-- Flips the selection (hebrew<->english keyboard layout); with no selection, flips the whole focused text box.
on run {input, parameters}
	-- shortcut: only the text part of the clipboard is restored, upgrade if non-text clipboards matter
	set saved to my clipText()
	set the clipboard to ""
	tell application "System Events"
		key code 8 using command down
		delay 0.2
		if (my clipText()) is "" then -- nothing selected: select all in the focused box
			key code 0 using command down
			delay 0.1
			key code 8 using command down
			delay 0.2
		end if
		set t to my clipText()
		if t is not "" then
			set the clipboard to my flipText(t)
			key code 9 using command down
			delay 0.3
		end if
	end tell
	set the clipboard to saved
	return input
end run

on clipText()
	try
		return the clipboard as text
	end try
	return ""
end clipText

on flipText(theText)
	set theComparisonCharacters to "qazwsxedcrfvtgbyhnujmik,ol.p;/QAZWSXEDCRFVTGBYHNUJMIK<OL>P:?/שז׳דסקגברכהאענטימוחצןלתםךץפף.],["
	set theSourceCharacters to "/שז׳דסקגברכהאענטימוחצןלתםךץפף./שז׳דסקגברכהאענטימוחצןלתםךץפף.qazwsxedcrfvtgbyhnujmik,ol.p;/[']"
	
	set theAlteredText to ""
	repeat with aCharacter in theText
		set theOffset to offset of aCharacter in theComparisonCharacters
		if theOffset is not 0 then
			set theAlteredText to (theAlteredText & character theOffset of theSourceCharacters) as string
		else
			set theAlteredText to (theAlteredText & aCharacter) as string
		end if
	end repeat
	return theAlteredText
end flipText