Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.SetRadioTimer'
function SetRadioTimer()
{
	// End:0x23
	if(__NFUN_130__(__NFUN_176__(CopRadioTime, CopRadioBase), __NFUN_151__(CopsAfterPlayer.Length, 0)))
	{
		CopRadioFloorBase();
	}
	// End:0x39
	if(__NFUN_178__(CopRadioTime, float(0)))
	{
		ResetCopRadioTime();		
	}
	else
	{
		// End:0x54
		if(__NFUN_176__(CopRadioTime, CopRadioTimerInterval))
		{
			__NFUN_280__(CopRadioTime, false);			
		}
		else
		{
			__NFUN_280__(CopRadioTimerInterval, false);
		}
	}
	return;
}
