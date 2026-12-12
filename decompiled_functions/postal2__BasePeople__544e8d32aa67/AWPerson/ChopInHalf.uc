Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.ChopInHalf'
function ChopInHalf()
{
	local @NULL instigatedBy;

	bMissingBottomHalf = true;
	bMissingLegParts = true;
	bMissingLimbs = true;
	// End:0x2B
	if(__NFUN_151__(Health, 0))
	{
		bTopHalfStartedAlive = true;
	}
	Damage = Health;
	// End:0x6B
	if(__NFUN_130__(__NFUN_119__(DamageType, Class'BaseFX.SuperShotgunBodyDamage'), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
	{
		__NFUN_264__(CutInHalfSound,,,,, GetRandPitch());
	}
	__NFUN_278__(Class'BasePeople.LimbExplode', self,, Location);
	SetBoneScale(9, __NFUN_172__(1.0000000, 1000.0000000), 'MALE01 pelvis');
	SetBoneScale(__NFUN_146__(9, 1), 1000.0000000, 'MALE01 spine1');
	Momentum = __NFUN_252__();
	Momentum.Z = 0.0000000;
	Momentum = __NFUN_213__(TopMomMag, __NFUN_226__(Momentum));
	__NFUN_184__(Momentum.Z, TopMomMag);
	__NFUN_184__(TrueHitLoc.Z, __NFUN_172__(CollisionHeight, float(2)));
	__NFUN_262__(false, false, false);
	usecoords = GetBoneCoords('MALE01 pelvis');
	userot = Rotator(usecoords.YAxis);
	__NFUN_162__(userot.Yaw, 32768);
	checkpoint = Location;
	__NFUN_185__(checkpoint.Z, CollisionHeight);
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Location, true);
	// End:0x196
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_184__(HitLocation.Z, __NFUN_171__(1.5000000, CollisionHeight));		
	}
	else
	{
		HitLocation = Location;
	}
	HalfTorsoStumps();
	// End:0x1D9
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		bottomh = __NFUN_278__(Class, Owner,, HitLocation);
	}
	// End:0x434
	if(__NFUN_119__(bottomh, none))
	{
		bottomh.bBottomHalfNewSpawn = true;
		bottomh.DestroyHead();
		bottomh.DestroyBoltons();
		bottomh.SetMyMesh(Mesh);
		bottomh.CharacterType = CharacterType;
		bottomh.Skins[0] = Skins[0];
		bottomh.bSkirt = false;
		bottomh.bPants = false;
		bottomh.DetermineClothing(GetItemName(string(Skins[0])));
		bottomh.DetermineClothing(GetItemName(string(Mesh)));
		GetAnimParams(0, CurrAnim, Animf, AnimR);
		bottomh.ShouldCower(bIsCowering);
		bottomh.ShouldCrouch(bIsCrouched);
		bottomh.ShouldDeathCrawl(bIsDeathCrawling);
		bottomh.PlayAnimAt(CurrAnim, 1.0000000, 0.0000000, 0, 1.0000000);
		// End:0x344
		if(__NFUN_129__(bTopHalfStartedAlive))
		{
			bottomh.bBottomWarpDeathAnim = true;
		}
		bottomh.SetBoneScale(9, 0.0000000, 'MALE01 spine1');
		bottomh.Health = 0;
		bottomh.OldTopHalfRotationKarma = userot;
		bottomh.OldTopHalfRotationAnim = Rotation;
		bottomh.PlayDying(Class'BaseFX.ScytheDamage', Location);
		bottomh.bMissingTopHalf = true;
		bottomh.bMissingLimbs = true;
		bottomh.BoneArr[0] = 0;
		bottomh.BoneArr[__NFUN_146__(0, 1)] = 0;
		bottomh.BoneArr[2] = 0;
		bottomh.BoneArr[__NFUN_146__(2, 1)] = 0;
		HalfPelvisStumps(bottomh);		
	}
	else
	{
		Exp = __NFUN_278__(Class'FX.PawnExplosion',,, usecoords.Origin);
		Exp.FitToNormal(usecoords.YAxis);
		TransferStump(4, int(Class'BasePeople.Stump'.default.LeftLegI), none);
		TransferStump(6, int(Class'BasePeople.Stump'.default.RightLegI), none);
	}
	BoneArr[4] = 0;
	BoneArr[__NFUN_146__(4, 1)] = 0;
	BoneArr[6] = 0;
	BoneArr[__NFUN_146__(6, 1)] = 0;
	__NFUN_262__(true, false, false);
	// End:0x4F6
	if(__NFUN_119__(AWDude(instigatedBy), none))
	{
		AWDude(instigatedBy).CutHalf(self);
	}
	return;
}
