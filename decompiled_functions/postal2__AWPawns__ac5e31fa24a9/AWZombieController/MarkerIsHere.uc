Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	// End:0x13
	if(__NFUN_258__(bliphere, Class'Postal2Game.DesiredThingMarker'))
	{		
	}
	else
	{
		// End:0x25
		if(__NFUN_114__(bliphere, Class'Postal2Game.DeadCatHitGuyMarker'))
		{			
		}
		else
		{
			// End:0x37
			if(__NFUN_114__(bliphere, Class'Postal2Game.HeadExplodeMarker'))
			{				
			}
			else
			{
				// End:0x4A
				if(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'))
				{					
				}
				else
				{
					// End:0x7C
					if(__NFUN_218__(blipLoc, Pawn.Location))
					{
						GetReadyToReactToDanger(bliphere, CreatorPawn, OriginActor, blipLoc);
					}
				}
			}
		}
	}
	return;
}
