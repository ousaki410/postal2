Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.MoonMan'
exec function MoonMan()
{
	local @NULL pv;

	// End:0x17
	if(__NFUN_129__(RecordCheater("MoonMan", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bMoonMan = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMoonMan);
	// End:0xEF
	foreach Outer.__NFUN_304__(Class'Engine.PhysicsVolume', pv)
	{
		// End:0xDA
		if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMoonMan)
		{
			pv.Gravity = MoonGravity;
			// End:0xEE
			continue;
		}
		pv.Gravity = EarthGravity;		
	}	
	P2Player(Outer).CommentOnCheating();
	return;
}
