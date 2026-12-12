Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Bullet'
exec function Bullet()
{
	// End:0x16
	if(__NFUN_129__(RecordCheater("Bullet", true)))
	{
		return;
	}
	// End:0x9C
	if(__NFUN_180__(Outer.Level.Game.GameSpeed, 1.0000000))
	{
		P2GameInfoSingle(Outer.Level.Game).PossibleSetGameSpeed(0.1000000);
		Outer.AddCameraEffect(BulletEffect);
		Outer.Pawn.__NFUN_264__(bts);		
	}
	else
	{
		P2GameInfoSingle(Outer.Level.Game).PossibleSetGameSpeed(1.0000000);
		Outer.RemoveCameraEffect(BulletEffect);
		Outer.Pawn.__NFUN_264__(bte);
	}
	return;
}
