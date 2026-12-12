Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.PlayerCheated'
final function PlayerCheated()
{
	local string Reason;

	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_123__(Reason, "Workshop game"), __NFUN_123__(Reason, "Using Workshop game mod")), __NFUN_123__(Reason, "Used EnableDebugMenu")), __NFUN_123__(Reason, "Debug Menu")))
	{
		bActuallyCheated = true;
		__NFUN_165__(CheatCodesUsed);
		__NFUN_231__(__NFUN_168__("========== PLAYER USED CHEATS. Reason:", Reason));
	}
	bCheated = true;
	__NFUN_231__(__NFUN_168__("========== PLAYER CHEATED. Reason:", Reason));
	return;
}
