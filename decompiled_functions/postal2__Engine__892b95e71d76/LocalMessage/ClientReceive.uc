Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LocalMessage.ClientReceive'
static function ClientReceive()
{
	local @NULL P;

	// End:0x45
	if(__NFUN_119__(P.myHUD, none))
	{
		P.myHUD.LocalizedMessage(default.Class, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	}
	// End:0xDF
	if(__NFUN_130__(__NFUN_130__(default.bIsConsoleMessage, __NFUN_119__(P.Player, none)), __NFUN_119__(P.Player.Console, none)))
	{
		P.Player.InteractionMaster.Process_Message(GetString(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject), 6.0000000, P.Player.LocalInteractions);
	}
	return;
}
