Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioPowerupInv.GetHints'
function GetHints()
{
	local @NULL PawnOwner;

	// End:0x58
	if(bAllowHints)
	{
		// End:0x27
		if(__NFUN_154__(int(PartnerState), int(1)))
		{
			str1 = Hint1;			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(int(PartnerState), int(2)))
			{
				str1 = Hint2;				
			}
			else
			{
				str1 = Hint3;
			}
		}
		InfiniteHintTime = 1;
	}
	return;
}
