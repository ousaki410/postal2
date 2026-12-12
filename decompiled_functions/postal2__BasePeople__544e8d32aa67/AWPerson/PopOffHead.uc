Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.PopOffHead'
function PopOffHead()
{
	local @NULL HitLocation;

	// End:0x8F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(DamageInstigator), none)), P2Pawn(DamageInstigator).bPlayer))
	{
		__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.HeadsLopped);
	}
	super.PopOffHead(HitLocation, Momentum);
	return;
}
