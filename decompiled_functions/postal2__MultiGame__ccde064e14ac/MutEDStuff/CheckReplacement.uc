Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MutEDStuff.CheckReplacement'
function CheckReplacement()
{
	local @NULL Other;

	// End:0x45
	if(__NFUN_119__(ShovelPickup(Other), none))
	{
		ReplaceWith(Other, "EDStuff.AxePickup");
		Other.LifeSpan = 0.1000000;		
	}
	else
	{
		// End:0x8E
		if(__NFUN_119__(PistolPickup(Other), none))
		{
			ReplaceWith(Other, "EDStuff.GSelectPickup");
			Other.LifeSpan = 0.1000000;			
		}
		else
		{
			// End:0xDB
			if(__NFUN_119__(PistolAmmoPickup(Other), none))
			{
				ReplaceWith(Other, "EDStuff.GSelectAmmoPickup");
				Other.LifeSpan = 0.1000000;				
			}
			else
			{
				// End:0x120
				if(__NFUN_119__(MachineGunPickup(Other), none))
				{
					ReplaceWith(Other, "EDStuff.MP5Pickup");
					Other.LifeSpan = 0.1000000;					
				}
				else
				{
					// End:0x169
					if(__NFUN_119__(MachinegunAmmoPickup(Other), none))
					{
						ReplaceWith(Other, "EDStuff.MP5AmmoPickup");
						Other.LifeSpan = 0.1000000;						
					}
					else
					{
						// End:0x1B0
						if(__NFUN_119__(GrenadePickup(Other), none))
						{
							ReplaceWith(Other, "EDStuff.DynamitePickup");
							Other.LifeSpan = 0.1000000;
						}
					}
				}
			}
		}
	}
	return true;
	return;
}
