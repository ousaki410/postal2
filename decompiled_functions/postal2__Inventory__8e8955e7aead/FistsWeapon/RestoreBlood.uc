Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsWeapon.RestoreBlood'
function RestoreBlood()
{
	local bool ReturnValue;

	// End:0x9B
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bKeepBlood), __NFUN_155__(BloodTextureIndex, 0)), __NFUN_130__(bForceBlood, __NFUN_155__(BloodTextureIndex, 0))))
	{
		SetBloodTexture(BloodTextures[__NFUN_147__(BloodTextureIndex, 1)]);
		SetHandsBloodTexture(FistsBloodTextures[__NFUN_147__(FistsBloodTextureIndex, 1)]);
		bForceBlood = false;
		return true;
	}
	return false;
	return;
}
