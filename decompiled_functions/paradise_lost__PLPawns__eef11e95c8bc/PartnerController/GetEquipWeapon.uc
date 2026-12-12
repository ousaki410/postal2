Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.GetEquipWeapon'
function GetEquipWeapon()
{
	local byte ReturnValue;

	// End:0x19
	if(__NFUN_155__(int(SuggestedWeapon), int(0)))
	{
		return SuggestedWeapon;		
	}
	else
	{
		// End:0x2A
		if(__NFUN_119__(PartnerMachineGun, none))
		{
			return 3;			
		}
		else
		{
			// End:0x3B
			if(__NFUN_119__(PartnerSniperRifle, none))
			{
				return 4;				
			}
			else
			{
				// End:0x4C
				if(__NFUN_119__(PartnerShotgun, none))
				{
					return 2;					
				}
				else
				{
					// End:0x5A
					if(__NFUN_119__(PartnerPistol, none))
					{
						return 1;
					}
				}
			}
		}
	}
	return 5;
	return;
}
