Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.Tick'
event Tick()
{
	local float Delta;

	super(Actor).Tick(Delta);
	p2p = GetPlayer();
	// End:0xC7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.Pawn, none)), __NFUN_151__(p2p.Pawn.Health, 0)), __NFUN_114__(p2p.Level.Pauser, none)), __NFUN_119__(TheGameState, none)), __NFUN_129__(p2p.__NFUN_281__('PlayerPrepSave'))))
	{
		__NFUN_184__(TheGameState.TimeElapsed, __NFUN_171__(Delta, __NFUN_172__(1.0000000, Level.TimeDilation)));
	}
	return;
}
