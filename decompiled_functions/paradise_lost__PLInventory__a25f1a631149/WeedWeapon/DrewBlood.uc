Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.DrewBlood'
function DrewBlood()
{
	// End:0x28
	if(__NFUN_150__(BloodTextureIndex, BloodSkins.Length))
	{
		SetBloodSkin(BloodSkins[BloodTextureIndex]);
		__NFUN_165__(BloodTextureIndex);
	}
	return;
}
