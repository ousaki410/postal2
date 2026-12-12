Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	// End:0x12
	if(__NFUN_114__(bliphere, Class'Postal2Game.HeadExplodeMarker'))
	{		
	}
	else
	{
		// End:0x24
		if(__NFUN_114__(bliphere, Class'Postal2Game.DeadBodyMarker'))
		{			
		}
		else
		{
			// End:0x37
			if(__NFUN_258__(bliphere, Class'Postal2Game.DesiredThingMarker'))
			{				
			}
			else
			{
				// End:0x49
				if(__NFUN_114__(bliphere, Class'Postal2Game.DeadCatHitGuyMarker'))
				{					
				}
				else
				{
					// End:0x62
					if(__NFUN_114__(bliphere, Class'Postal2Game.PanicMarker'))
					{
						CheckForFirstTimeWeaponSeen(none);						
					}
					else
					{
						// End:0x71
						if(__NFUN_114__(bliphere, Class'Postal2Game.GunfireMarker'))
						{
						}
					}
				}
			}
		}
	}
	return;
}
