Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	super.InitBySpawner(initsp);
	newsp = AWBasePawnSpawner(initsp);
	// End:0xB0
	if(__NFUN_119__(newsp, none))
	{
		// End:0x54
		if(__NFUN_181__(newsp.InitChargeFreq, float(-1)))
		{
			ChargeFreq = newsp.InitChargeFreq;
		}
		// End:0x82
		if(__NFUN_181__(newsp.InitVomitFreq, float(-1)))
		{
			VomitFreq = newsp.InitVomitFreq;
		}
		// End:0xB0
		if(__NFUN_181__(newsp.InitMoanFreq, float(-1)))
		{
			MoanFreq = newsp.InitMoanFreq;
		}
	}
	return;
}
