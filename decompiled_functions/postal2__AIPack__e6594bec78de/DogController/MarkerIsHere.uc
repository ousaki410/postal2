Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	// End:0x23
	if(__NFUN_258__(bliphere, Class'Postal2Game.DesiredThingMarker'))
	{
		CheckDesiredThing(OriginActor, bliphere);		
	}
	else
	{
		// End:0x35
		if(__NFUN_114__(bliphere, Class'Postal2Game.DeadCatHitGuyMarker'))
		{			
		}
		else
		{
			// End:0x47
			if(__NFUN_114__(bliphere, Class'Postal2Game.HeadExplodeMarker'))
			{				
			}
			else
			{
				// End:0x5A
				if(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'))
				{					
				}
				else
				{
					// End:0x99
					if(__NFUN_130__(__NFUN_218__(blipLoc, Pawn.Location), __NFUN_114__(MyBone, none)))
					{
						GetReadyToReactToDanger(bliphere, CreatorPawn, OriginActor, blipLoc);
					}
				}
			}
		}
	}
	return;
}
