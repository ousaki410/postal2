Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2BloodWeapon.RestoreBlood'
function RestoreBlood()
{
	local bool ReturnValue;

	// End:0x87
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bKeepBlood), __NFUN_155__(BloodTextureIndex, 0)), __NFUN_130__(bForceBlood, __NFUN_155__(BloodTextureIndex, 0))))
	{
		SetBloodTexture(BloodTextures[__NFUN_147__(BloodTextureIndex, 1)]);
		bForceBlood = false;
		return true;
	}
	return false;
	return;
}
