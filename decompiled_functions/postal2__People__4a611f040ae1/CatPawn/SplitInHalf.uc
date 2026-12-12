Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.SplitInHalf'
function SplitInHalf()
{
	local @NULL EventInstigator;

	usec = GetBoneCoords('Bip01 Spine1');
	HitLocation = usec.Origin;
	PartRot = Rotator(__NFUN_211__(usec.ZAxis));
	__NFUN_161__(PartRot.Pitch, 16000);
	MoveRot = Rotator(usec.XAxis);
	addmom = __NFUN_214__(__NFUN_212__(Velocity, Mass), float(2));
	HitLocation = __NFUN_215__(__NFUN_213__(float(25), Vector(MoveRot)), usec.Origin);
	Momentum = __NFUN_215__(__NFUN_213__(PartMomMag, __NFUN_215__(__NFUN_226__(__NFUN_216__(HitLocation, Location)), __NFUN_213__(0.0100000, __NFUN_252__()))), addmom);
	__NFUN_184__(Momentum.Z, float(__NFUN_167__(int(PartMomMag))));
	usePart = __NFUN_278__(PartClass, self,, HitLocation, Rotation);
	// End:0x13D
	if(__NFUN_119__(usePart, none))
	{
		usePart.SetupAnimalPart(Skins[0], AmbientGlow, PartRot,, true);
		usePart.GiveMomentum(Momentum);
		usePart.ConvertToFrontHalf();
	}
	HitLocation = __NFUN_215__(__NFUN_213__(float(__NFUN_143__(25)), Vector(MoveRot)), usec.Origin);
	Momentum = __NFUN_215__(__NFUN_213__(__NFUN_169__(PartMomMag), __NFUN_215__(__NFUN_226__(__NFUN_216__(HitLocation, Location)), __NFUN_213__(0.0100000, __NFUN_252__()))), addmom);
	__NFUN_184__(Momentum.Z, float(__NFUN_167__(int(PartMomMag))));
	usePart = __NFUN_278__(PartClass, self,, HitLocation, Rotation);
	// End:0x20E
	if(__NFUN_119__(usePart, none))
	{
		usePart.SetupAnimalPart(Skins[0], AmbientGlow, PartRot,, true);
		usePart.GiveMomentum(Momentum);
		usePart.ConvertToBackHalf();
	}
	__NFUN_278__(Class'BasePeople.LimbExplode', self,, usec.Origin);
	__NFUN_264__(CutPartSound,,,,, GetRandPitch());
	bChunkedUp = true;
	Health = 0;
	// End:0x27F
	if(__NFUN_119__(Controller, none))
	{
		// End:0x273
		if(Controller.bIsPlayer)
		{
			Controller.PawnDied(self);			
		}
		else
		{
			Controller.__NFUN_279__();
		}
	}
	__NFUN_279__();
	return;
}
