Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.GetHints'
function GetHints()
{
	local string str1;

	// End:0x2D
	if(bAllowHints)
	{
		// End:0x20
		if(bShowHint1)
		{
			str1 = HudHint1;			
		}
		else
		{
			str2 = HudHint2;
		}
		return true;
	}
	return false;
	return;
}
