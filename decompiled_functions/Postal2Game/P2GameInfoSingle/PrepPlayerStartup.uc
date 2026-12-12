Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.Startup.PrepPlayerStartup'
function PrepPlayerStartup()
{
	local @NULL p2p;

	p2p = GetPlayer();
	// End:0x2F
	if(__NFUN_129__(Level.IsDemoBuild()))
	{
		p2p.PrepForSave();
	}
	// End:0x82
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfGame), TheGameState.bForceMap))
	{
		p2p.ForceMapUp();
		TheGameState.bForceMap = false;
	}
	return;
}
