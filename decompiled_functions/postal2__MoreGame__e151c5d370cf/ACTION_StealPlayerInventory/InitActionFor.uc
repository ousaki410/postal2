Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_StealPlayerInventory.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	p2p = GetPlayer(C);
	// End:0x2E
	if(bStealEverything)
	{
		p2p.PlayerGotRobbed(none, true);		
	}
	else
	{
		i = 0;
		J0x35:

		// End:0x69 [Loop If]
		if(__NFUN_150__(i, ItemsToSteal.Length))
		{
			p2p.PlayerGotRobbed(ItemsToSteal[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x35;
		}
	}
	// End:0xB9
	if(bRemovePickupsFromVolume)
	{
		// End:0xB8
		foreach C.__NFUN_304__(Class'Engine.Volume', V, VolumeTag)
		{
			// End:0xB6
			foreach V.__NFUN_307__(Class'Engine.Pickup', pick)
			{
				pick.__NFUN_279__();				
			}						
		}		
	}
	return false;
	return;
}
