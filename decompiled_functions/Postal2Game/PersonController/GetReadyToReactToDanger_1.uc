Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchForViolence.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0xA7
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_114__(dangerhere, Class'Postal2Game.KickHitNothingMarker')), __NFUN_114__(P2Pawn(InterestPawn), CreatorPawn)))
	{
		// End:0xA4
		if(__NFUN_130__(__NFUN_130__(__NFUN_180__(SayTime, float(0)), __NFUN_176__(__NFUN_195__(), 0.1000000)), __NFUN_177__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location)), __NFUN_171__(float(2), P2Pawn(InterestPawn).MyFoot.UseMeleeDist))))
		{
			GotoStateSave(__NFUN_284__(), 'WatchTheCrazy');
		}		
	}
	else
	{
		global.GetReadyToReactToDanger(dangerhere, CreatorPawn, OriginActor, blipLoc, StateChange);
	}
	return;
}
