Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.PostBeginPlay'
simulated function PostBeginPlay()
{
	local int i;

	super.PostBeginPlay();
	OurPlayer = P2Player(Owner);
	// End:0x52
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		IssuedTo = P2GameInfo(Level.Game).GetIssuedTo();
	}
	// End:0x99
	foreach __NFUN_313__(Class'Postal2Game.AnimalPawn', Animal)
	{
		// End:0x98
		if(Animal.__NFUN_303__('CowPawn'))
		{
			RadarAnimalPawns.Insert(RadarAnimalPawns.Length, 1);
			RadarAnimalPawns[__NFUN_147__(RadarAnimalPawns.Length, 1)] = Animal;
		}		
	}	
	return;
}
