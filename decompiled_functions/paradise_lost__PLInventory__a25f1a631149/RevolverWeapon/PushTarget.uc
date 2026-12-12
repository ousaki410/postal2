Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.PushTarget'
function PushTarget()
{
	local @NULL Other;

	MarkedTargets.Insert(MarkedTargets.Length, 1);
	MarkedTargets[__NFUN_147__(MarkedTargets.Length, 1)] = Other;
	// End:0x50
	if(__NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		__NFUN_162__(ExecutionLevel, ExecutionCost);
	}
	return;
}
