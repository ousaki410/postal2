Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.PopOffHead'
function PopOffHead()
{
	local @NULL HitLocation;

	// End:0x8F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(DamageInstigator), none)), P2Pawn(DamageInstigator).bPlayer))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.HeadsLopped);
	}
	super(P2Pawn).PopOffHead(HitLocation, Momentum);
	// End:0x1AE
	if(__NFUN_130__(__NFUN_114__(FluidSpout, none), P2GameInfo(Level.Game).AllowBloodSpouts()))
	{
		// End:0x128
		if(__NFUN_119__(Head(myHead).PukeStream, none))
		{
			FluidSpout = __NFUN_278__(Class'FX.PukePourFeeder', self,, Location);
			FluidSpout.SetFluidType(Head(myHead).PukeStream.MyType);			
		}
		else
		{
			usec = GetBoneCoords('MALE01 head');
			sblood = __NFUN_278__(StumpBloodClass, self,, usec.Origin);
			AttachToBone(sblood, 'MALE01 head');
		}
		// End:0x1AE
		if(__NFUN_119__(FluidSpout, none))
		{
			FluidSpout.MyOwner = self;
			FluidSpout.SetStartSpeeds(100.0000000, 10.0000000);
			AttachToBone(FluidSpout, 'MALE01 head');
			SnapSpout(true);
		}
	}
	DetachFromBone(myHead);
	Head(myHead).StopPuking();
	Head(myHead).StopDripping();
	myHead.SetupAfterDetach();
	HeadBloodTrail = __NFUN_278__(Class'FX.BloodChunksDripping', self);
	HeadBloodTrail.Emitters[0].RespawnDeadParticles = false;
	HeadBloodTrail.__NFUN_298__(self);
	myHead.__NFUN_113__('Dead');
	myHead.GiveMomentum(Momentum);
	headeffects = __NFUN_278__(Class'FX.PoppedHeadEffects',,, HitLocation);
	headeffects.SetRelativeMotion(Momentum, Velocity);
	DissociateHead(false);
	return;
}
