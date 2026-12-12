Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.RestoreBlood'
function RestoreBlood()
{
	local bool ReturnValue;

	// End:0x9B
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bKeepBlood), __NFUN_155__(BloodTextureIndex, 0)), __NFUN_130__(bForceBlood, __NFUN_155__(BloodTextureIndex, 0))))
	{
		SetBloodSkin(BloodSkins[__NFUN_147__(BloodTextureIndex, 1)]);
		SetBloodSkin2(BloodSkins2[__NFUN_147__(BloodTextureIndex, 1)]);
		bForceBlood = false;
		return true;
	}
	return false;
	return;
}
