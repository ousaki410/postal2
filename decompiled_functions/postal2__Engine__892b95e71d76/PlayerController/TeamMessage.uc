Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.TeamMessage'
event TeamMessage()
{
	local @NULL PRI;

	// End:0x29
	if(__NFUN_119__(myHUD, none))
	{
		myHUD.Message(PRI, S, Type);
	}
	// End:0x77
	if(__NFUN_130__(__NFUN_132__(__NFUN_254__(Type, 'Say'), __NFUN_254__(Type, 'TeamSay')), __NFUN_119__(PRI, none)))
	{
		S = __NFUN_112__(__NFUN_112__(PRI.PlayerName, ": "), S);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_119__(Player, none), __NFUN_119__(Player.Console, none)))
	{
		Player.Console.Message(S, 6.0000000);
	}
	// End:0xF5
	if(__NFUN_119__(Player, none))
	{
		Player.InteractionMaster.Process_Message(S, 6.0000000, Player.LocalInteractions);
	}
	return;
}
