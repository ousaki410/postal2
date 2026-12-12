Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.oldTheQuick'
exec function oldTheQuick()
{
	local @NULL thisinv;

	// End:0x18
	if(__NFUN_129__(RecordCheater("TheQuick", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bTheQuick = true;
	P2Player(Outer).ChangeAllWeaponSpeeds(1.0000000);
	return;
}
