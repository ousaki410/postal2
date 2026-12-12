Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLPointsKActorExplodable.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(KActor).PostBeginPlay();
	// End:0x2A
	foreach __NFUN_313__(Class'GameTypes.AWTrigger', CounterTrigger, Event)
	{
		// End:0x29
		if(__NFUN_119__(CounterTrigger, none))
		{
			// End:0x2A
			break;
		}		
	}	
	// End:0x59
	if(__NFUN_114__(CounterTrigger, none))
	{
		__NFUN_231__("ERROR: Unable to find AWTrigger");
	}
	// End:0x6E
	if(__NFUN_177__(PeeHealth, float(0)))
	{
		bUsePeeHealth = true;
	}
	return;
}
