Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.ExplodeHead'
function ExplodeHead()
{
	local @NULL HitLocation;

	// End:0x2B
	if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		HitLocation = myHead.Location;
	}
	super(P2Pawn).ExplodeHead(HitLocation, Momentum);
	Head(myHead).PinataStyleExplodeEffects(HitLocation, Momentum);
	BloodDrips = int(__NFUN_171__(__NFUN_195__(), float(4)));
	i = 0;
	J0x70:

	// End:0x94 [Loop If]
	if(__NFUN_150__(i, BloodDrips))
	{
		DripBloodOnGround(Momentum);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x70;
	}
	// End:0x1B4
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(FluidSpout, none), __NFUN_119__(Level.Game, none)), Level.Game.bIsSingleplayer))
	{
		// End:0x12E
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
		// End:0x1B4
		if(__NFUN_119__(FluidSpout, none))
		{
			FluidSpout.MyOwner = self;
			FluidSpout.SetStartSpeeds(100.0000000, 10.0000000);
			AttachToBone(FluidSpout, 'MALE01 neck');
			SnapSpout(true);
		}
	}
	myHead = none;
	bHasHead = false;
	return;
}
