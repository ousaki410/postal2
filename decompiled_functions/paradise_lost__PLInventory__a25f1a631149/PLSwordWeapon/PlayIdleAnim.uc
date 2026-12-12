Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PLSwordWeapon.PlayIdleAnim'
simulated function PlayIdleAnim()
{
	// End:0x42
	if(__NFUN_176__(__NFUN_195__(), 0.2500000))
	{
		// End:0x2D
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			__NFUN_259__('Idle_Taunt1', WeaponSpeedIdle, 0.0000000);			
		}
		else
		{
			__NFUN_259__('Idle_Taunt2', WeaponSpeedIdle, 0.0000000);
		}		
	}
	else
	{
		__NFUN_259__('Idle', WeaponSpeedIdle, 0.0000000);
	}
	return;
}
