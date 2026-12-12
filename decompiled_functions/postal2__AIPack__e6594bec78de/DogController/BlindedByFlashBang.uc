Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.BlindedByFlashBang'
function BlindedByFlashBang()
{
	local @NULL Doer;

	SetAttacker(Doer);
	Dest = __NFUN_252__();
	Dest.Z = 0.0000000;
	Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(300), __NFUN_171__(__NFUN_195__(), float(300))), Dest), MyPawn.Location);
	HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
	// End:0x9E
	if(__NFUN_119__(HitActor, none))
	{
		MovePointFromWall(HitLocation, HitNormal, MyPawn);		
	}
	else
	{
		HitLocation = Dest;
	}
	RaisePointFromGround(HitLocation, MyPawn);
	Dest = HitLocation;
	SetEndPoint(Dest, 70.0000000);
	// End:0xE7
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('AttackTarget');
	GotoStateSave('RunningScared');
	return;
}
