Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.SetLogStates'
exec function SetLogStates()
{
	local int t;

	// End:0x4F
	if(__NFUN_151__(t, 1))
	{
		LogStates = 1;
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo LogStates"), string(LogStates)));		
	}
	else
	{
		// End:0x9E
		if(__NFUN_150__(t, 0))
		{
			LogStates = 0;
			ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo LogStates"), string(LogStates)));			
		}
		else
		{
			LogStates = t;
		}
	}
	return;
}
