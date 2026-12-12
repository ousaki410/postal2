Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.AddTextMessageEx'
function AddTextMessageEx()
{
	local string M;

	// End:0x2C
	if(__NFUN_130__(bMessageBeep, MessageClass.default.bBeep))
	{
		PlayerOwner.PlayBeepSound();
	}
	i = 0;
	J0x33:

	// End:0x5E [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x54
		if(__NFUN_122__(TextMessages[i], ""))
		{
			// [Explicit Break]
			goto J0x5E;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x33;
	}
	J0x5E:

	// End:0xD8
	if(__NFUN_154__(i, 4))
	{
		i = 0;
		J0x71:

		// End:0xD8 [Loop If]
		if(__NFUN_150__(i, __NFUN_147__(4, 1)))
		{
			TextMessages[i] = TextMessages[__NFUN_146__(i, 1)];
			MessageLife[i] = MessageLife[__NFUN_146__(i, 1)];
			TextMessageColors[i] = TextMessageColors[__NFUN_146__(i, 1)];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x71;
		}
	}
	TextMessages[i] = M;
	MessageLife[i] = __NFUN_174__(Level.TimeSeconds, MsgLife);
	tstart = __NFUN_126__(M, "(-*Team..)");
	// End:0x1C5
	if(__NFUN_132__(__NFUN_258__(MessageClass, Class'FPSGame.TeamSayMessagePlus'), __NFUN_151__(tstart, 0)))
	{
		TextMessageColors[i] = TeamSayColor;
		revisedteamstr = __NFUN_234__(M, __NFUN_147__(__NFUN_147__(__NFUN_125__(M), tstart), __NFUN_125__("(-*Team..)")));
		savedname = __NFUN_128__(M, __NFUN_147__(tstart, 2));
		M = __NFUN_112__(__NFUN_112__(savedname, " (Team): "), revisedteamstr);
		TextMessages[i] = M;		
	}
	else
	{
		// End:0x1E9
		if(__NFUN_258__(Class'FPSGame.SayMessagePlus', MessageClass))
		{
			TextMessageColors[i] = SayColor;			
		}
		else
		{
			TextMessageColors[i] = CategoryFormats[0].Color;
		}
	}
	return;
}
