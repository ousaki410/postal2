Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	// End:0x12
	if(__NFUN_114__(bliphere, Class'Postal2Game.HeadExplodeMarker'))
	{		
	}
	else
	{
		// End:0x25
		if(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'))
		{			
		}
		else
		{
			// End:0x38
			if(__NFUN_258__(bliphere, Class'Postal2Game.DesiredThingMarker'))
			{				
			}
			else
			{
				// End:0x6A
				if(__NFUN_218__(blipLoc, Pawn.Location))
				{
					GetReadyToReactToDanger(bliphere, CreatorPawn, OriginActor, blipLoc);
				}
			}
		}
	}
	return;
}
