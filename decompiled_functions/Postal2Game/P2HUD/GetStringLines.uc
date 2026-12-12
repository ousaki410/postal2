Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.GetStringLines'
function GetStringLines()
{
	local string S;

	Text = S;
	// End:0x63
	if(__NFUN_154__(LineSize, 0))
	{
		// End:0x44
		if(__NFUN_132__(__NFUN_152__(lang, 2), __NFUN_151__(lang, 3)))
		{
			LineSize = 75;
			brChar = " ";			
		}
		else
		{
			// End:0x63
			if(__NFUN_154__(lang, 3))
			{
				LineSize = 40;
				brChar = "，";
			}
		}
	}
	J0x63:

	// End:0x1BA [Loop If]
	if(__NFUN_123__(Text, ""))
	{
		Lines.Insert(Lines.Length, 1);
		LineIndex = __NFUN_147__(Lines.Length, 1);
		J0x8B:

		// End:0x1B7 [Loop If]
		if(__NFUN_130__(__NFUN_123__(Text, ""), __NFUN_150__(__NFUN_125__(Lines[LineIndex]), LineSize)))
		{
			CharIndex = __NFUN_126__(Text, brChar);
			RightText = __NFUN_234__(Text, __NFUN_147__(__NFUN_147__(__NFUN_125__(Text), CharIndex), 1));
			J0xE0:

			// End:0x122 [Loop If]
			if(__NFUN_130__(__NFUN_123__(RightText, ""), __NFUN_154__(__NFUN_126__(RightText, brChar), 0)))
			{
				RightText = __NFUN_234__(Text, __NFUN_147__(__NFUN_125__(RightText), 1));
				__NFUN_161__(CharIndex, 1);
				// [Loop Continue]
				goto J0xE0;
			}
			// End:0x13A
			if(__NFUN_150__(CharIndex, 0))
			{
				CharIndex = __NFUN_125__(Text);
			}
			Result = __NFUN_112__(Lines[LineIndex], __NFUN_128__(Text, __NFUN_146__(CharIndex, 1)));
			// End:0x185
			if(__NFUN_130__(__NFUN_151__(__NFUN_125__(Result), LineSize), __NFUN_151__(__NFUN_125__(Lines[LineIndex]), 0)))
			{
				// [Explicit Break]
				goto J0x1B7;
			}
			Lines[LineIndex] = Result;
			Text = __NFUN_234__(Text, __NFUN_147__(__NFUN_147__(__NFUN_125__(Text), CharIndex), 1));
			// [Loop Continue]
			goto J0x8B;
		}
		J0x1B7:

		// [Loop Continue]
		goto J0x63;
	}
	return;
	return;
}
