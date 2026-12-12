Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerGettingMugged.CheckMugger'
function CheckMugger()
{
	// End:0x52
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(InterestPawn, none), __NFUN_114__(PersonController(InterestPawn.Controller), none)), __NFUN_129__(PersonController(InterestPawn.Controller).__NFUN_281__('DoPlayerMugging'))))
	{
		UnhookPlayerGetMugged();
	}
	return;
}
