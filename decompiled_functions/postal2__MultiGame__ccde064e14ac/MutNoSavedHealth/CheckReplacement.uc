Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MutNoSavedHealth.CheckReplacement'
function CheckReplacement()
{
	local @NULL Other;

	// End:0x39
	if(__NFUN_119__(CrackPickup(Other), none))
	{
		return __NFUN_129__(ReplaceWith(Other, "Inventory.MedKitPickup"));		
	}
	else
	{
		// End:0x71
		if(__NFUN_119__(FastFoodPickup(Other), none))
		{
			return __NFUN_129__(ReplaceWith(Other, "Inventory.DonutPickup"));			
		}
		else
		{
			// End:0xBD
			if(__NFUN_119__(MultiPickup(Other), none))
			{
				MultiPickup(Other).SwapClass(Class'Inventory.CrackPickup', Class'Inventory.MedKitPickup');
				MultiPickup(Other).SwapClass(Class'Inventory.FastFoodPickup', Class'Inventory.DonutPickup');
			}
		}
	}
	return true;
	return;
}
