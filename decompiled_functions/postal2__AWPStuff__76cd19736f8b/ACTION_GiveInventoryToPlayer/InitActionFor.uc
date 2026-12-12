Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ACTION_GiveInventoryToPlayer.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = GetPlayerPawn(C);
	// End:0xC0
	if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(InvType, none)))
	{
		thisinv = P.CreateInventoryByClass(InvType);
		// End:0xC0
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(thisinv), none), __NFUN_119__(P2AmmoInv(Weapon(thisinv).AmmoType), none)), __NFUN_129__(P2AmmoInv(Weapon(thisinv).AmmoType).default.bInfinite)))
		{
			P2AmmoInv(Weapon(thisinv).AmmoType).bInfinite = false;
		}
	}
	return false;
	return;
}
