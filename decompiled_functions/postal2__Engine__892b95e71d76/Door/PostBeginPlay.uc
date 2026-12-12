Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Door.PostBeginPlay'
function PostBeginPlay()
{
	local @NULL Dist;

	// End:0x9F
	if(__NFUN_255__(DoorTrigger, 'None'))
	{
		// End:0x28
		foreach __NFUN_304__(Class'Engine.Actor', RecommendedTrigger, DoorTrigger)
		{
			// End:0x28
			break;			
		}		
		// End:0x9F
		if(__NFUN_119__(RecommendedTrigger, none))
		{
			Dist = __NFUN_216__(Location, RecommendedTrigger.Location);
			// End:0x9F
			if(__NFUN_176__(__NFUN_186__(Dist.Z), RecommendedTrigger.CollisionHeight))
			{
				Dist.Z = 0.0000000;
				// End:0x9F
				if(__NFUN_176__(__NFUN_225__(Dist), RecommendedTrigger.CollisionRadius))
				{
					RecommendedTrigger = none;
				}
			}
		}
	}
	bBlocked = __NFUN_130__(bInitiallyClosed, bBlockedWhenClosed);
	bDoorOpen = __NFUN_129__(bInitiallyClosed);
	super(Actor).PostBeginPlay();
	return;
}
