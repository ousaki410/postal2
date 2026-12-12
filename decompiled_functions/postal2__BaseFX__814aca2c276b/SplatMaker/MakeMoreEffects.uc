Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.SplatMaker.MakeMoreEffects'
simulated function MakeMoreEffects()
{
	local @NULL newRot;

	// End:0x4C
	if(__NFUN_119__(mysplatclass, none))
	{
		newRot = Rotator(__NFUN_211__(Vector(Rotation)));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		__NFUN_278__(mysplatclass, Owner,, Location, newRot);
	}
	return;
}
