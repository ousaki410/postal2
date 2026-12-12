Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.WaitingOnBlade.PutDown'
simulated function PutDown()
{
	local bool ReturnValue;

	GetAnimParams(0, Anim, frame, Rate);
	// End:0x66
	if(__NFUN_132__(bWeaponUp, __NFUN_176__(frame, 0.7500000)))
	{
		__NFUN_113__('DownWeaponEmpty');
		// End:0x4D
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			ServerThrownEmpty();
		}
		// End:0x63
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			ClientThrownEmpty();
		}		
	}
	else
	{
		bChangeWeapon = true;
	}
	return true;
	return;
}
