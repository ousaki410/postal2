Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.IncreaseCopRadioTime'
function IncreaseCopRadioTime()
{
	// End:0x1B
	if(__NFUN_180__(CopRadioTime, float(0)))
	{
		CopRadioTime = CopRadioBase;		
	}
	else
	{
		__NFUN_184__(CopRadioTime, CopRadioInc);
	}
	// End:0x49
	if(__NFUN_177__(CopRadioTime, CopRadioMax))
	{
		CopRadioTime = CopRadioMax;
		bWantedLevelMaxed = true;
	}
	__NFUN_280__(CopRadioTimerInterval, false);
	return;
}
