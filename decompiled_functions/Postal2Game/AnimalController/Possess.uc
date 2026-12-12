Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.Possess'
function Possess()
{
	local @NULL aPawn;

	super.Possess(aPawn);
	MyPawn = AnimalPawn(Pawn);
	// End:0x45
	if(__NFUN_114__(MyPawn, none))
	{
		PrintStateError("Possess: MyPawn is None");
	}
	MyPawn.SetMovementPhysics();
	// End:0x7B
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		MyPawn.__NFUN_3970__(2);
	}
	MyNextLabel = 'Begin';
	OldEndPoint = MyPawn.Location;
	PersonalSpace = __NFUN_174__(__NFUN_171__(1.5000000, MyPawn.CollisionRadius), __NFUN_171__(__NFUN_195__(), __NFUN_171__(3.3000000, MyPawn.CollisionRadius)));
	P2GameInfoSingle(Level.Game).BaseMod.ModifyNPC(Pawn);
	HookHero(FPSPawn(FindActorByTag(MyPawn.HeroTag)));
	return;
}
