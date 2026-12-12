Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.PunctureHead'
function PunctureHead()
{
	local @NULL HitLocation;

	super(P2Pawn).PunctureHead(HitLocation, Momentum);
	// End:0x4D
	if(__NFUN_178__(__NFUN_195__(), 0.5000000))
	{
		headeffects = __NFUN_278__(Class'FX.PuncturedHeadEffects',,, HitLocation);
		headeffects.SetRelativeMotion(Momentum, Velocity);		
	}
	else
	{
		// End:0x10A
		if(__NFUN_130__(__NFUN_114__(FluidSpout, none), P2GameInfo(Level.Game).AllowBloodSpouts()))
		{
			FluidSpout = __NFUN_278__(Class'BasePeople.BloodSpoutFeeder', self,, Location);
			FluidSpout.MyOwner = self;
			startoff.X = __NFUN_171__(__NFUN_169__(__NFUN_195__()), Momentum.X);
			startoff.Y = __NFUN_171__(__NFUN_169__(__NFUN_195__()), Momentum.Y);
			FluidSpout.SetStartSpeeds(100.0000000, 10.0000000, startoff);
			AttachToBone(FluidSpout, 'MALE01 head');
			SnapSpout(true);
		}
	}
	return;
}
