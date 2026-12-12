Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Volume.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x40
	if(__NFUN_130__(__NFUN_255__(AssociatedActorTag, 'None'), __NFUN_255__(AssociatedActorTag, 'None')))
	{
		// End:0x3F
		foreach __NFUN_304__(Class'Engine.Actor', AssociatedActor, AssociatedActorTag)
		{
			// End:0x3F
			break;			
		}		
	}
	// End:0x5B
	if(__NFUN_119__(AssociatedActor, none))
	{
		__NFUN_113__('AssociatedTouch');
		InitialState = __NFUN_284__();
	}
	return;
}
