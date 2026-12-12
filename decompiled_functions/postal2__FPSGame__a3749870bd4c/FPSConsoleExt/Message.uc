Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsoleExt.Message'
event Message()
{
	local string Msg;

	// End:0x29
	if(__NFUN_154__(Scrollback.Length, MaxScrollbackSize))
	{
		Scrollback.Remove(0, 1);
		SBHead = __NFUN_147__(MaxScrollbackSize, 1);		
	}
	else
	{
		__NFUN_165__(SBHead);
	}
	Scrollback.Length = __NFUN_146__(Scrollback.Length, 1);
	Scrollback[SBHead] = Msg;
	super(Console).Message(Msg, MsgLife);
	return;
}
