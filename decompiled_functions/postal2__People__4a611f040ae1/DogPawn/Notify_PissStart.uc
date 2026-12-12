Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.DogPawn.Notify_PissStart'
simulated function Notify_PissStart()
{
	local @NULL checkurine;

	// End:0xA7
	if(__NFUN_114__(UrineStream, none))
	{
		checkurine = __NFUN_278__(Class'FX.UrinePourFeeder', self,, Location);
		// End:0x9B
		if(__NFUN_132__(__NFUN_114__(AnimalController(Controller), none), AnimalController(Controller).PissingValid()))
		{
			UrineStream = checkurine;
			UrinePourFeeder(UrineStream).MyOwner = self;
			__NFUN_183__(UrinePourFeeder(UrineStream).InitialSpeedZPlus, float(4));
			AttachToBone(UrineStream, 'Bip01 pelvis');
			SnapStream();			
		}
		else
		{
			checkurine.__NFUN_279__();
		}
	}
	return;
}
