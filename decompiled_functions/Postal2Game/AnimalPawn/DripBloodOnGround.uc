Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.DripBloodOnGround'
function DripBloodOnGround()
{
	local @NULL Momentum;

	__NFUN_182__(Momentum.X, __NFUN_195__());
	__NFUN_182__(Momentum.Y, __NFUN_195__());
	Momentum = __NFUN_226__(Momentum);
	Momentum.Z = -0.7000000;
	checkpoint = __NFUN_215__(Location, __NFUN_213__(float(800), Momentum));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Location, true);
	// End:0xBD
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bWorldGeometry), __NFUN_177__(HitNormal.Z, 0.9000000)))
	{
		__NFUN_278__(Class'Postal2Game.BloodDripSplatMaker', self,, HitLocation, Rotator(HitNormal));
	}
	return;
}
