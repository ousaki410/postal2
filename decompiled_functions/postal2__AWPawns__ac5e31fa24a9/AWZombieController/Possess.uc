Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.Possess'
function Possess()
{
	local @NULL aPawn;

	super.Possess(aPawn);
	ZPawn = AWZombie(Pawn);
	// End:0x44
	if(__NFUN_114__(ZPawn, none))
	{
		PrintStateError("Possess: ZPawn is None");
	}
	ZPawn.SetMovementPhysics();
	// End:0x76
	if(ZPawn.bFloating)
	{
		ZPawn.__NFUN_3970__(4);		
	}
	else
	{
		// End:0x9D
		if(__NFUN_154__(int(ZPawn.Physics), int(1)))
		{
			ZPawn.__NFUN_3970__(2);
		}
	}
	MyNextLabel = 'Begin';
	OldEndPoint = ZPawn.Location;
	PersonalSpace = __NFUN_174__(__NFUN_171__(1.5000000, ZPawn.CollisionRadius), __NFUN_171__(__NFUN_195__(), __NFUN_171__(3.3000000, ZPawn.CollisionRadius)));
	RampDifficulty();
	return;
}
