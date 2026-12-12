Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerWeapon.EndLightning'
simulated function EndLightning()
{
	local bool bForce;

	// End:0xA6
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(Instigator.PressingFire()), __NFUN_129__(AmmoType.HasAmmo())), bForce))
	{
		// End:0x5E
		if(__NFUN_119__(mylightning, none))
		{
			DetachFromBone(mylightning);
			mylightning.__NFUN_279__();
			mylightning = none;
		}
		// End:0xA6
		if(__NFUN_119__(mypawnlightning, none))
		{
			// End:0x93
			if(__NFUN_130__(__NFUN_119__(mypawnlightning, none), __NFUN_119__(EffectsPawn, none)))
			{
				DetachFromBone(mypawnlightning);
				EffectsPawn = none;
			}
			mypawnlightning.__NFUN_279__();
			mypawnlightning = none;
		}
	}
	return;
}
