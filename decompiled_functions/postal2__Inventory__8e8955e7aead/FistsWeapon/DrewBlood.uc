Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsWeapon.DrewBlood'
function DrewBlood()
{
	// End:0x28
	if(__NFUN_150__(BloodTextureIndex, BloodTextures.Length))
	{
		SetBloodTexture(BloodTextures[BloodTextureIndex]);
		__NFUN_165__(BloodTextureIndex);
	}
	// End:0x50
	if(__NFUN_150__(FistsBloodTextureIndex, FistsBloodTextures.Length))
	{
		SetHandsBloodTexture(FistsBloodTextures[FistsBloodTextureIndex]);
		__NFUN_165__(FistsBloodTextureIndex);
	}
	return;
}
