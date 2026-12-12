Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.RestoreBlood'
function RestoreBlood()
{
	local bool ReturnValue;

	// End:0x87
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bKeepBlood), __NFUN_155__(BloodTextureIndex, 0)), __NFUN_130__(bForceBlood, __NFUN_155__(BloodTextureIndex, 0))))
	{
		SetBloodSkin(BloodSkins[__NFUN_147__(BloodTextureIndex, 1)]);
		bForceBlood = false;
		return true;
	}
	return false;
	return;
}
