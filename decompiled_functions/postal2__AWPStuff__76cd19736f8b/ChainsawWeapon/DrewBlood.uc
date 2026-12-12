Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.DrewBlood'
function DrewBlood()
{
	// End:0x28
	if(__NFUN_150__(BloodTextureIndex, BloodSkins.Length))
	{
		SetBloodSkin(BloodSkins[BloodTextureIndex]);
		__NFUN_165__(BloodTextureIndex);
	}
	// End:0x50
	if(__NFUN_150__(BloodTextureIndex2, BloodSkins2.Length))
	{
		SetBloodSkin2(BloodSkins2[BloodTextureIndex2]);
		__NFUN_165__(BloodTextureIndex2);
	}
	return;
}
