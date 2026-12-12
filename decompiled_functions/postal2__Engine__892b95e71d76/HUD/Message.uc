Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.Message'
simulated function Message()
{
	local @NULL PRI;

	// End:0x18
	if(bMessageBeep)
	{
		PlayerOwner.PlayBeepSound();
	}
	// End:0x59
	if(__NFUN_132__(__NFUN_254__(MsgType, 'Say'), __NFUN_254__(MsgType, 'TeamSay')))
	{
		Msg = __NFUN_112__(__NFUN_112__(PRI.PlayerName, ": "), Msg);
	}
	AddTextMessage(Msg, Class'Engine.LocalMessage');
	return;
}
