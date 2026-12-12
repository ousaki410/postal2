Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.BloodHit'
function BloodHit()
{
	local @NULL BloodHitLocation;

	Dir = __NFUN_216__(BloodHitLocation, Location);
	Dir = __NFUN_226__(__NFUN_216__(BloodHitLocation, Location));
	BloodOffset = __NFUN_213__(__NFUN_171__(0.2000000, CollisionRadius), Dir);
	BloodOffset.Z = __NFUN_171__(BloodOffset.Z, 0.7500000);
	__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, __NFUN_215__(BloodHitLocation, BloodOffset), Rotator(Dir));
	checkpoint = __NFUN_215__(BloodHitLocation, __NFUN_213__(float(450), __NFUN_226__(Momentum)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, BloodHitLocation, true);
	// End:0xE8
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, Location, Rotator(HitNormal));
	}
	// End:0xFF
	if(__NFUN_178__(__NFUN_195__(), 0.7000000))
	{
		DripBloodOnGround(Momentum);
	}
	return;
}
