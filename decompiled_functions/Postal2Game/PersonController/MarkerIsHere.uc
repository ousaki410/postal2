Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	// End:0x170
	if(__NFUN_129__(MyPawn.bIgnoresSenses))
	{
		// End:0x36
		if(__NFUN_114__(bliphere, Class'Postal2Game.ParadeMarker'))
		{
			SetupWatchParade(OriginActor, Reacted);			
		}
		else
		{
			// End:0x5D
			if(__NFUN_114__(bliphere, Class'Postal2Game.HeadExplodeMarker'))
			{
				WatchHeadExplode(P2Pawn(OriginActor), Reacted);				
			}
			else
			{
				// End:0x89
				if(__NFUN_114__(bliphere, Class'Postal2Game.DeadCatHitGuyMarker'))
				{
					WatchDeadCatHitGuy(P2Pawn(OriginActor), P2Pawn(CreatorPawn));					
				}
				else
				{
					// End:0xA6
					if(__NFUN_114__(bliphere, Class'Postal2Game.DeadHeadMarker'))
					{
						CheckDeadHead(OriginActor);						
					}
					else
					{
						// End:0xC9
						if(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'))
						{
							CheckDeadBody(P2Pawn(OriginActor));							
						}
						else
						{
							// End:0xEC
							if(__NFUN_258__(bliphere, Class'Postal2Game.FunnyThingMarker'))
							{
								WatchFunnyThing(P2Pawn(OriginActor));								
							}
							else
							{
								// End:0x10F
								if(__NFUN_258__(bliphere, Class'Postal2Game.DesiredThingMarker'))
								{
									CheckDesiredThing(OriginActor, bliphere);									
								}
								else
								{
									// End:0x170
									if(__NFUN_218__(blipLoc, Pawn.Location))
									{
										GetReadyToReactToDanger(bliphere, CreatorPawn, OriginActor, blipLoc, Reacted);
										// End:0x170
										if(__NFUN_154__(int(Reacted), 1))
										{
											MyPawn.DropBoltons(MyPawn.Velocity);
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return;
}
