Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.ExplodeHead'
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
	// End:0x1E3
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(FluidSpout, none), __NFUN_119__(Level.Game, none)), Level.Game.bIsSingleplayer))
	{
		// End:0x142
		if(__NFUN_119__(Head(myHead).PukeStream, none))
		{
			Head(myHead).StopPuking();
			FluidSpout = __NFUN_278__(Class'FX.PukePourFeeder', self,, Location);
			FluidSpout.SetFluidType(Head(myHead).PukeStream.MyType);			
		}
		else
		{
			// End:0x198
			if(P2GameInfo(Level.Game).AllowBloodSpouts())
			{
				// End:0x183
				if(bCheapBloodSpouts)
				{
					FluidSpout = __NFUN_278__(Class'BasePeople.BloodSpoutFeederCheap', self,, Location);					
				}
				else
				{
					FluidSpout = __NFUN_278__(Class'BasePeople.BloodSpoutFeeder', self,, Location);
				}
			}
		}
		// End:0x1E3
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
