Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	super(Pawn).PostNetBeginPlay();
	// End:0x3C
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		AnimBlendParams(2, 0.0000000);
		// End:0x3C
		if(__NFUN_152__(Health, 0))
		{
			__NFUN_259__(GetAnimDeath(), 10000.0000000);
		}
	}
	return;
}
