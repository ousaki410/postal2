Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.NotifyPartnerPickup'
function NotifyPartnerPickup()
{
	local @NULL PartnerPickup;

	// End:0x1B
	if(__NFUN_119__(PistolPickup(PartnerPickup), none))
	{
		bHasPistol = true;		
	}
	else
	{
		// End:0x36
		if(__NFUN_119__(ShotGunPickup(PartnerPickup), none))
		{
			bHasShotgun = true;			
		}
		else
		{
			// End:0x51
			if(__NFUN_119__(MachineGunPickup(PartnerPickup), none))
			{
				bHasMachineGun = true;				
			}
			else
			{
				// End:0x69
				if(__NFUN_119__(RiflePickup(PartnerPickup), none))
				{
					bHasSniperRifle = true;
				}
			}
		}
	}
	return;
}
