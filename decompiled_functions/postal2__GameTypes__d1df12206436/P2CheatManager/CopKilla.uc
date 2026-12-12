Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.CopKilla'
exec function CopKilla()
{
	local @NULL C;

	// End:0x18
	if(__NFUN_129__(RecordCheater("CopKilla", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bCopKilla = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bCopKilla);
	// End:0xCA
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bCopKilla)
	{
		Outer.ClientMessage("CopKilla ON");		
	}
	else
	{
		Outer.ClientMessage("CopKilla OFF");
	}
	return;
}
