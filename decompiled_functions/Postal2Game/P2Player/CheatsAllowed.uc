Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheatsAllowed'
function CheatsAllowed()
{
	local bool ReturnValue;

	// End:0x60
	if(__NFUN_132__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).bAllowCManager, __NFUN_119__(Pawn, none)), __NFUN_151__(Pawn.Health, 0))))
	{
		return true;
	}
	return false;
	return;
}
