Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.SlitThroat'
function SlitThroat()
{
	local @NULL instigatedBy;

	// End:0x82
	if(__NFUN_130__(__NFUN_114__(FluidSpout, none), P2GameInfo(Level.Game).AllowBloodSpouts()))
	{
		FluidSpout = __NFUN_278__(Class'BasePeople.ThroatBloodSpoutFeeder', self,, Location);
		FluidSpout.MyOwner = self;
		FluidSpout.SetStartSpeeds(100.0000000, 10.0000000);
		AttachToBone(FluidSpout, 'MALE01 head');
		SnapSpoutThroat(true);
	}
	bHadThroatSlit = true;
	// End:0xB8
	if(__NFUN_119__(PersonController(Controller), none))
	{
		PersonController(Controller).GotThroatCut(FPSPawn(instigatedBy));
	}
	return;
}
