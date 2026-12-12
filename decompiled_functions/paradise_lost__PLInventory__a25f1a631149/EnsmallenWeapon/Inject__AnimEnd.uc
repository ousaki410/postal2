Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenWeapon.Inject.AnimEnd'
function AnimEnd()
{
	local int Channel;

	// End:0x3A
	if(__NFUN_181__(LastFireTimeSeconds, Level.TimeSeconds))
	{
		// End:0x33
		if(__NFUN_119__(MyHelper, none))
		{
			MyHelper.__NFUN_113__('ShrinkingTarget');
		}
		__NFUN_113__('InjectFinish');
	}
	return;
}
