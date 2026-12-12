Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.CatConvert'
function CatConvert()
{
	local @NULL CatSkin;

	SetDrawType(2);
	LinkMesh(Mesh);
	// End:0x2B
	if(__NFUN_119__(CatSkin, none))
	{
		Skins[0] = CatSkin;
	}
	__NFUN_260__('fall');
	AmbientSound = Sound'AnimalSounds.Cat.CatScream_loop1';
	RocketBounce = Sound'WeaponSounds.flesh_explode';
	bCatRider = true;
	return;
}
