Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ReceiveLocalizedMessage'
simulated event ReceiveLocalizedMessage()
{
	local Class Message;

	Message.static.ClientReceive(self, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	// End:0x9A
	if(__NFUN_130__(__NFUN_130__(Message.default.bIsConsoleMessage, __NFUN_119__(Player, none)), __NFUN_119__(Player.Console, none)))
	{
		Player.Console.Message(Message.static.GetString(self, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject), 0.0000000);
	}
	return;
}
