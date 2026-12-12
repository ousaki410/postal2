Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_P2Screen.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	p2p = GetPlayer(C);
	// End:0xD2
	if(__NFUN_119__(p2p, none))
	{
		switch(screen)
		{
			// End:0x70
			case 0:
				// End:0x43
				if(bMapRevealErrands)
				{
					p2p.DisplayMapErrands();					
				}
				else
				{
					// End:0x5E
					if(bMapRevealHaters)
					{
						p2p.DisplayMapHaters();						
					}
					else
					{
						p2p.DisplayMap();
					}
				}
				// End:0xD2
				break;
			// End:0x87
			case 1:
				p2p.DisplayVote();
				// End:0xD2
				break;
			// End:0x9E
			case 2:
				p2p.DisplayNews();
				// End:0xD2
				break;
			// End:0xB5
			case 3:
				p2p.DisplayPick();
				// End:0xD2
				break;
			// End:0xCC
			case 4:
				p2p.DisplayStats();
				// End:0xD2
				break;
			// End:0xFFFF
			default:
				// End:0xD2
				break;
				break;
		}
	}
	return false;
	return;
}
