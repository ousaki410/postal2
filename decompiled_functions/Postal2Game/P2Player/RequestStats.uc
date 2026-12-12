Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.RequestStats'
exec function RequestStats()
{
	// End:0x0D
	if(__NFUN_129__(DebugEnabled()))
	{
		return;
	}
	// End:0x9D
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x9A
		if(__NFUN_130__(__NFUN_155__(int(Pawn.Physics), int(2)), __NFUN_129__(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_129__(Pawn.Weapon.__NFUN_281__('Idle'))))))
		{
			DisplayStats(P2GameInfoSingle(Level.Game).MainMenuURL);
		}		
	}
	else
	{
		__NFUN_232__("DisplayLoad() should not be called in multiplayer game.");
	}
	return;
}
