Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.Message'
simulated function Message()
{
	local @NULL PRI;

	switch(MsgType)
	{
		// End:0x3E
		case 'Say':
			Msg = __NFUN_112__(__NFUN_112__(PRI.PlayerName, ": "), Msg);
			MessageClass = Class'FPSGame.SayMessagePlus';
			// End:0xC6
			break;
		// End:0x8C
		case 'TeamSay':
			Msg = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(PRI.PlayerName, "("), PRI.GetLocationName()), "): "), Msg);
			MessageClass = Class'FPSGame.TeamSayMessagePlus';
			// End:0xC6
			break;
		// End:0xB5
		case 'CriticalEvent':
			MessageClass = Class'FPSGame.CriticalEventPlus';
			LocalizedMessage(MessageClass, 0, none, none, none, Msg);
			return;
		// End:0xFFFF
		default:
			MessageClass = Class'FPSGame.StringMessagePlus';
			// End:0xC6
			break;
			break;
	}
	AddTextMessageEx(Msg, float(MessageClass.default.Lifetime), MessageClass);
	return;
}
