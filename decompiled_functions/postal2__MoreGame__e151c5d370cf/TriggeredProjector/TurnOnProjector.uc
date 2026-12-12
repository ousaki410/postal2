Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredProjector.TurnOnProjector'
function TurnOnProjector()
{
	bActive = true;
	AttachProjector();
	// End:0x28
	if(bLevelStatic)
	{
		AbandonProjector();
		bReprojectAfterLoad = true;		
	}
	else
	{
		bReprojectAfterLoad = false;
	}
	return;
}
