Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FastFoodPickup.Pickup.ValidTouch'
function ValidTouch()
{
	local @NULL Other;

	// End:0x73
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(P2GameInfo(Level.Game).InNightmareMode(), __NFUN_119__(P2Pawn(Other), none)), __NFUN_179__(float(P2Pawn(Other).Health), P2Pawn(Other).HealthMax)), __NFUN_129__(bUseForErrands)))
	{
		return false;		
	}
	else
	{
		return super.ValidTouch(Other);
	}
	return;
}
