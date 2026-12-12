Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.SetupActors'
function SetupActors()
{
	gs = GetGameSingle().TheGameState;
	// End:0x84
	if(__NFUN_114__(HeadMarker, none))
	{
		HeadMarker = ViewportOwner.Actor.__NFUN_278__(Class'FPSGame.RawActor', ViewportOwner.Actor);
		HeadMarker.SetStaticMesh(HeadMesh);
		HeadMarker.SetDrawType(8);
		HeadMarker.bUnlit = true;
	}
	// End:0xF3
	if(__NFUN_114__(TrailMarker, none))
	{
		TrailMarker = ViewportOwner.Actor.__NFUN_278__(Class'FPSGame.RawActor', ViewportOwner.Actor);
		TrailMarker.SetStaticMesh(TrailMesh);
		TrailMarker.SetDrawType(8);
		TrailMarker.bUnlit = true;
	}
	return;
}
