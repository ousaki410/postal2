Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLCowController.StandBump'
event StandBump()
{
	local @NULL Other;

	// End:0x46
	if(__NFUN_132__(__NFUN_114__(Pawn(Other), none), __NFUN_129__(Pawn(Other).Weapon.__NFUN_303__('BucketWeapon'))))
	{
		super.StandBump(Other, StateChange);
	}
	return;
}
