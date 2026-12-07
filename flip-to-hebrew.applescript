-- Flips the selection (hebrew<->english keyboard layout); with no selection, flips the whole focused text box.
on run {input, parameters}
	-- shortcut: only the text part of the clipboard is restored, upgrade if non-text clipboards matter
	set saved to my clipText()
	set the clipboard to ""
	set flipped to ""
	try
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
				set flipped to my flipText(t)
				set the clipboard to flipped
				key code 9 using command down
				delay 0.3
			end if
		end tell
	on error errMsg number errNum -- e.g. keystrokes not allowed: give the clipboard back
		set the clipboard to saved
		error errMsg number errNum
	end try
	set the clipboard to saved
	if flipped is not "" then switchLanguage(flipped)
	return input
end run

on switchLanguage(theText)
	-- AppleScript cannot call the input source API, so a bit of JavaScript does it
	-- shortcut: macOS picks the layout for the language, filter the enabled list if it ever picks a disabled one
	set js to "function run(argv) { ObjC.import(\"Carbon\"); const t = argv[argv.length - 1]; const he = (t.match(/[\\u0590-\\u05FF]/g) || []).length; const en = (t.match(/[A-Za-z]/g) || []).length; if (he || en) $.TISSelectInputSource($.TISCopyInputSourceForLanguage($(he > en ? \"he\" : \"en\"))) }"
	try -- a failed switch must not break the flip
		do shell script "osascript -l JavaScript -e " & quoted form of js & " -- " & quoted form of theText
	end try
end switchLanguage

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