Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.AllowedInClassicGame'
function AllowedInClassicGame()
{
	local @NULL CheckA;

	// End:0x209
	if(__NFUN_132__(__NFUN_119__(P2WeaponPickup(CheckA), none), __NFUN_119__(P2AmmoPickup(CheckA), none)))
	{
		xPatchManagerCheck();
		// End:0x209
		if(__NFUN_132__(InClassicMode(), xManager.bAlwaysOGWeapons))
		{
			// End:0x7D
			if(InClassicMode())
			{
				bNoAWWeapons = xManager.bNoAWWeapons;
				bCheckExceptions = xManager.bAllowExceptions;				
			}
			else
			{
				bNoAWWeapons = xManager.bNoAWWeaponsRG;
				bCheckExceptions = xManager.bAllowExceptionsRG;
			}
			i = 0;
			J0xB0:

			// End:0x209 [Loop If]
			if(__NFUN_150__(i, NonClassicPickupList.Length))
			{
				// End:0x1FF
				if(__NFUN_123__(NonClassicPickupList[i].ClassName, ""))
				{
					// End:0x12A
					if(__NFUN_132__(__NFUN_130__(__NFUN_242__(NonClassicPickupList[i].bAWPickup, true), IsWeekend()), __NFUN_130__(__NFUN_242__(NonClassicPickupList[i].bAWPickup, true), __NFUN_129__(bNoAWWeapons))))
					{
						bException = true;						
					}
					else
					{
						// End:0x159
						if(bCheckExceptions)
						{
							bException = xManager.IsException(NonClassicPickupList[i].ClassName);
						}
					}
					// End:0x1FF
					if(__NFUN_129__(bException))
					{
						// End:0x193
						if(__NFUN_119__(NonClassicPickupList[i].MyClass, none))
						{
							PickupClass = NonClassicPickupList[i].MyClass;							
						}
						else
						{
							PickupClass = Class<Actor>(DynamicLoadObject(NonClassicPickupList[i].ClassName, Class'Core.Class'));
							NonClassicPickupList[i].MyClass = PickupClass;
							default.NonClassicPickupList[i].MyClass = PickupClass;
						}
						// End:0x1FF
						if(__NFUN_114__(CheckA.Class, PickupClass))
						{
							return false;
						}
					}
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xB0;
			}
		}
	}
	return true;
	return;
}
