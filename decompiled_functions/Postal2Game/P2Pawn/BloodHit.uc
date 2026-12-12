Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.BloodHit'
function BloodHit()
{
	local @NULL BloodHitLocation;

	Dir = __NFUN_216__(BloodHitLocation, Location);
	Dir = __NFUN_226__(__NFUN_216__(BloodHitLocation, Location));
	BloodOffset = __NFUN_213__(__NFUN_171__(0.2000000, CollisionRadius), Dir);
	BloodOffset.Z = __NFUN_171__(BloodOffset.Z, 0.7500000);
	// End:0x86
	if(__NFUN_129__(bReceivedHeadShot))
	{
		__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, __NFUN_215__(BloodHitLocation, BloodOffset), Rotator(Dir));		
	}
	else
	{
		__NFUN_278__(Class'Postal2Game.BloodImpactHeadShotMaker', self,, __NFUN_215__(BloodHitLocation, BloodOffset), Rotator(Dir));
	}
	checkpoint = __NFUN_215__(BloodHitLocation, __NFUN_213__(float(450), __NFUN_226__(Momentum)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, BloodHitLocation, true);
	// End:0x113
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, HitLocation, Rotator(HitNormal));
	}
	// End:0x12A
	if(__NFUN_178__(__NFUN_195__(), 0.7000000))
	{
		DripBloodOnGround(Momentum);
	}
	return;
}
