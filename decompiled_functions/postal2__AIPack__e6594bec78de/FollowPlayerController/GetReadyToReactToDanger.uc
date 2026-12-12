Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.FollowPlayerController.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0x19B
	if(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(DudePawn, none)))
	{
		// End:0xB7
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(PersonController(CreatorPawn.Controller), none), __NFUN_114__(PersonController(CreatorPawn.Controller).Attacker, DudePawn)), __NFUN_130__(__NFUN_119__(AnimalController(CreatorPawn.Controller), none), __NFUN_114__(AnimalController(CreatorPawn.Controller).Attacker, DudePawn))))
		{
			SetAttacker(CreatorPawn);
			GotoStateSave('AttackTarget');
			return;			
		}
		else
		{
			// End:0x19B
			if(__NFUN_114__(CreatorPawn, DudePawn))
			{
				// End:0x19B
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(DudePawn.Controller), none), __NFUN_119__(FPSPawn(P2Player(DudePawn.Controller).Enemy), none)), __NFUN_129__(FPSPawn(P2Player(DudePawn.Controller).Enemy).bPlayerIsFriend)), __NFUN_151__(P2Player(DudePawn.Controller).Enemy.Health, 0)))
				{
					SetAttacker(FPSPawn(P2Player(DudePawn.Controller).Enemy));
					GotoStateSave('AttackTarget');
					return;
				}
			}
		}
	}
	super(PoliceController).GetReadyToReactToDanger(dangerhere, CreatorPawn, OriginActor, blipLoc, StateChange);
	return;
}
