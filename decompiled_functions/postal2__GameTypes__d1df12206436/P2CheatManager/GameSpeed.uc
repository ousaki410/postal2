Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.GameSpeed'
exec function GameSpeed()
{
	local float t;

	// End:0x22
	if(__NFUN_129__(RecordCheater(__NFUN_168__("GameSpeed", string(t)), true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.CheatGameSpeed = t;
	__NFUN_231__(__NFUN_168__("changed cheat game speed TO", string(P2GameInfoSingle(Outer.Level.Game).TheGameState.CheatGameSpeed)));
	Outer.Level.Game.SetGameSpeed(t);
	return;
}
