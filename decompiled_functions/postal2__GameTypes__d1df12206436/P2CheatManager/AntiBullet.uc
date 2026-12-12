Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.AntiBullet'
exec function AntiBullet()
{
	// End:0x1A
	if(__NFUN_129__(RecordCheater("AntiBullet", true)))
	{
		return;
	}
	// End:0x8C
	if(__NFUN_180__(Outer.Level.Game.GameSpeed, 1.0000000))
	{
		P2GameInfoSingle(Outer.Level.Game).PossibleSetGameSpeed(5.0000000);
		Outer.Pawn.__NFUN_264__(bte);		
	}
	else
	{
		P2GameInfoSingle(Outer.Level.Game).PossibleSetGameSpeed(1.0000000);
		Outer.Pawn.__NFUN_264__(bts);
	}
	return;
}
