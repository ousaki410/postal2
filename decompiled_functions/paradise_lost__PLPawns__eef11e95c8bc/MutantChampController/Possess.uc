Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	MutantChamp = MutantChamp(aPawn);
	// End:0x3F
	if(__NFUN_119__(MutantChamp, none))
	{
		MutantChamp.MutantChampController = self;
		SetupBoltons();		
	}
	else
	{
		LogDebug("ERROR: MutantChamp not found");
	}
	aPawn.__NFUN_3970__(2);
	InterpSizeEndTime = __NFUN_174__(StunShotTime, StunRecoverTime);
	AddTimer(0.1000000, 'FindPostalDude', true);
	return;
}
