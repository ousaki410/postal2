Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.SetupBloodSkin'
function SetupBloodSkin()
{
	local @NULL machweap;

	machweap = MacheteWeapon(Instigator.Weapon);
	// End:0x62
	if(__NFUN_130__(__NFUN_119__(machweap, none), __NFUN_155__(machweap.BloodTextureIndex, 0)))
	{
		Skins[0] = machweap.BloodTextures[__NFUN_147__(machweap.BloodTextureIndex, 1)];
	}
	return;
}
