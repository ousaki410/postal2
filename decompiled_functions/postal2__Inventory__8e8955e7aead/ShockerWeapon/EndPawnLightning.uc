Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerWeapon.EndPawnLightning'
function EndPawnLightning()
{
	// End:0x48
	if(__NFUN_119__(mypawnlightning, none))
	{
		// End:0x35
		if(__NFUN_130__(__NFUN_119__(mypawnlightning, none), __NFUN_119__(EffectsPawn, none)))
		{
			DetachFromBone(mypawnlightning);
			EffectsPawn = none;
		}
		mypawnlightning.__NFUN_279__();
		mypawnlightning = none;
	}
	return;
}
