Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.DoSoundAndLight'
function DoSoundAndLight()
{
	local @NULL fe;

	// End:0x6E
	foreach __NFUN_321__(Class'BaseFX.FireEmitter', fe, 1024.0000000, Location)
	{
		// End:0x35
		if(__NFUN_129__(fe.bDynamicLight))
		{
			__NFUN_165__(lightcount);
		}
		// End:0x50
		if(__NFUN_119__(fe.AmbientSound, none))
		{
			__NFUN_165__(soundcount);
		}
		Dist = __NFUN_225__(__NFUN_216__(fe.Location, Location));		
	}	
	// End:0x85
	if(__NFUN_154__(soundcount, 0))
	{
		AmbientSound = BurningSound;
	}
	// End:0xA6
	if(__NFUN_130__(__NFUN_154__(lightcount, 0), bAllowDynamicLight))
	{
		SetupAsLight(64.0000000);
	}
	return;
}
