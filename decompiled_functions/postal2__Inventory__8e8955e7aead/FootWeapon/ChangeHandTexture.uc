Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FootWeapon.ChangeHandTexture'
simulated function ChangeHandTexture()
{
	local @NULL NewHandsTexture;

	i = 0;
	J0x07:

	// End:0x47 [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0x3D
		if(__NFUN_114__(default.Skins[i], DefHandsTexture))
		{
			Skins[i] = NewHandsTexture;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Skins[0] = NewFootTexture;
	return;
}
