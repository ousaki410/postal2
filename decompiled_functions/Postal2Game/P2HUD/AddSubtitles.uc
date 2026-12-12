Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.AddSubtitles'
function AddSubtitles()
{
	local string N;

	L = __NFUN_125__(S);
	halfLines = __NFUN_145__(MaxSubtitlesLines, 2);
	shortslength = 10;
	// End:0x38
	if(__NFUN_150__(Priority, 2))
	{
		addTime = true;
	}
	// End:0x6B
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Priority, 0), __NFUN_150__(L, shortslength)), __NFUN_151__(Subtitles.Length, __NFUN_147__(MaxSubtitlesLines, 1))))
	{
		return;
	}
	// End:0x9B
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Priority, 1), __NFUN_150__(L, shortslength)), __NFUN_151__(Subtitles.Length, halfLines)))
	{
		return;
	}
	// End:0xBB
	if(__NFUN_130__(__NFUN_151__(Priority, 2), __NFUN_151__(Subtitles.Length, halfLines)))
	{
		return;
	}
	// End:0xF5
	if(__NFUN_123__(N, ""))
	{
		GetStringLines(__NFUN_112__(__NFUN_112__(__NFUN_112__("", N), ": "), S), MyFont, TextLines, lang);		
	}
	else
	{
		GetStringLines(S, MyFont, TextLines, lang);
	}
	i = 0;
	J0x116:

	// End:0x191 [Loop If]
	if(__NFUN_150__(i, TextLines.Length))
	{
		// End:0x15F
		if(__NFUN_154__(i, 0))
		{
			InsertSubtitle(N, TextLines[i], DisplayTime, NameColor, TextColor, addTime);
			// [Explicit Continue]
			goto J0x187;
		}
		InsertSubtitle("", TextLines[i], DisplayTime, NameColor, TextColor, addTime);
		J0x187:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x116;
	}
	Subtitles[__NFUN_147__(Subtitles.Length, 1)].Border = true;
	return;
}
