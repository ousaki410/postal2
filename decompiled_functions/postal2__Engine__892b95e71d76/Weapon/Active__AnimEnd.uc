Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.Active.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x10
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');
	}
	// End:0x2C
	if(__NFUN_114__(Owner, none))
	{
		global.AnimEnd(0);
		__NFUN_113__('None');		
	}
	else
	{
		// End:0x57
		if(bWeaponUp)
		{
			// End:0x4E
			if(__NFUN_154__(int(Role), int(ROLE_Authority)))
			{
				Finish();				
			}
			else
			{
				ClientFinish();
			}			
		}
		else
		{
			PlayPostSelect();
			bWeaponUp = true;
		}
	}
	CheckAnimating();
	return;
}
