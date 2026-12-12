Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.Destroyed'
event Destroyed()
{
	// End:0x7A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bPersistent, __NFUN_119__(P2GameInfoSingle(Level.Game), none)), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), bChunkedUp))
	{
		P2GameInfoSingle(Level.Game).TheGameState.AddPersistentPawn(self);
	}
	// End:0x91
	if(__NFUN_119__(UrineStream, none))
	{
		UrineStream.__NFUN_279__();
	}
	super.Destroyed();
	return;
}
