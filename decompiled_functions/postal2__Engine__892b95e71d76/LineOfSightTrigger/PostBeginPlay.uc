Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LineOfSightTrigger.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	RequiredViewDir = __NFUN_188__(__NFUN_172__(__NFUN_171__(float(MaxViewAngle), 3.1415927), float(180)));
	// End:0x5C
	if(__NFUN_130__(__NFUN_255__(SeenActorTag, 'None'), __NFUN_255__(SeenActorTag, 'None')))
	{
		// End:0x5B
		foreach __NFUN_304__(Class'Engine.Actor', SeenActor, SeenActorTag)
		{
			// End:0x5B
			break;			
		}		
	}
	return;
}
