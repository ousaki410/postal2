Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ThroatBloodSpoutFeeder.Tick'
function Tick()
{
	local float DeltaTime;

	super(FluidPourFeeder).Tick(DeltaTime);
	__NFUN_184__(PumpingTime, DeltaTime);
	// End:0x31
	if(__NFUN_177__(PumpingTime, 0.8000000))
	{
		PumpingTime = 0.0000000;
	}
	DirOffset.X = __NFUN_187__(DeltaTime);
	InitialPourSpeed = __NFUN_174__(__NFUN_171__(PumpingTime, PourSpeedRatio), PourSpeedBase);
	InitialSpeedZPlus = InitialPourSpeed;
	__NFUN_185__(PourSpeedRatio, __NFUN_171__(PourReduction, DeltaTime));
	// End:0x93
	if(__NFUN_178__(PourSpeedRatio, float(0)))
	{
		ToggleFlow(0.0000000, false);
	}
	return;
}
