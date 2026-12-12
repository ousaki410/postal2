Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GunRadarPlugInv.GetHints'
function GetHints()
{
	local @NULL PawnOwner;

	// End:0x22
	if(bAllowHints)
	{
		str1 = Hint1;
		str2 = Hint2;		
	}
	else
	{
		// End:0x43
		if(__NFUN_129__(bActive))
		{
			str1 = Hint4;
			InfiniteHintTime = 1;			
		}
		else
		{
			str1 = Hint3;
			InfiniteHintTime = 1;
		}
	}
	return;
}
