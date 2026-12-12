Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.HandlePlayerSightReaction'
function HandlePlayerSightReaction()
{
	local @NULL LookPawn;

	p2p = P2Player(LookPawn.Controller);
	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_155__(int(p2p.SightReaction), int(MyPawn.0))), __NFUN_114__(InterestPawn, none)), __NFUN_114__(Attacker, none)))
	{
		// End:0x95
		if(MyPawn.SetupNextState(p2p.SightReaction, LookPawn))
		{
			GotoNextState();
			StateChange = 1;
		}
	}
	return;
}
