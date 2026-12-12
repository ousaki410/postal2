Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL checkpawn;

	super(Actor).PostNetBeginPlay();
	// End:0x5C
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', checkpawn)
	{
		// End:0x5B
		if(__NFUN_130__(__NFUN_114__(checkpawn, Owner), __NFUN_114__(checkpawn.myHead, none)))
		{
			checkpawn.myHead = self;
			MyBody = PersonPawn(checkpawn);
		}		
	}	
	return;
}
