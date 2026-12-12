Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.BloodSpray'
function BloodSpray()
{
	local @NULL BloodHitLocation;

	Dir = __NFUN_216__(BloodHitLocation, Location);
	Dir = __NFUN_226__(__NFUN_216__(BloodHitLocation, Location));
	BloodOffset = __NFUN_213__(__NFUN_171__(0.2000000, CollisionRadius), Dir);
	BloodOffset.Z = __NFUN_171__(BloodOffset.Z, 0.7500000);
	forward1 = __NFUN_226__(__NFUN_216__(Location, BloodHitLocation));
	up1.Z = 1.0000000;
	usecross = __NFUN_220__(forward1, up1);
	sprayb = __NFUN_278__(SprayBloodClass, self,, __NFUN_215__(BloodHitLocation, BloodOffset), Rotator(Dir));
	sprayb.SetSpray(usecross);
	checkpoint = __NFUN_215__(BloodHitLocation, __NFUN_213__(float(450), __NFUN_226__(Momentum)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, BloodHitLocation, true);
	// End:0x138
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		__NFUN_278__(Class'Postal2Game.BloodMachinegunSplatMaker', self,, HitLocation, Rotator(HitNormal));
	}
	// End:0x14F
	if(__NFUN_178__(__NFUN_195__(), 0.7000000))
	{
		DripBloodOnGround(Momentum);
	}
	return;
}
