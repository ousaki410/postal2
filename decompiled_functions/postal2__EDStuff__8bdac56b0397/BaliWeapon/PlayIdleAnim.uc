Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BaliWeapon.PlayIdleAnim'
simulated function PlayIdleAnim()
{
	// End:0x21
	if(__NFUN_178__(__NFUN_195__(), 0.1500000))
	{
		__NFUN_259__('Idle', WeaponSpeedAltIdle, 0.0000000);		
	}
	else
	{
		__NFUN_259__('Idle_Static', WeaponSpeedIdle, 0.0000000);
	}
	return;
}
