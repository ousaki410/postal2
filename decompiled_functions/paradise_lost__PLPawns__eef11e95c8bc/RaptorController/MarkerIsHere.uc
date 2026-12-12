Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("marker is here", string(bliphere)), string(CreatorPawn)), string(OriginActor)), string(blipLoc)));
	// End:0xD8
	if(__NFUN_130__(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'), __NFUN_132__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)), Attacker.bDeleteMe)))
	{
		InterestPawn = CreatorPawn;
		InterestActor = OriginActor;
		SetEndPoint(InterestActor.Location, 140.0000000);
		// End:0xBF
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('InvestigateDeadThing');
		GotoStateSave('WalkToTarget');		
	}
	else
	{
		super.MarkerIsHere(bliphere, CreatorPawn, OriginActor, blipLoc);
	}
	return;
}
