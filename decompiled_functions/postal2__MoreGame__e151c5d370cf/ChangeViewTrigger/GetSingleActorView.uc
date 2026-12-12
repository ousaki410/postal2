Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.GetSingleActorView'
function GetSingleActorView()
{
	local @NULL ReturnValue;

	// End:0x1D
	foreach __NFUN_304__(Class'Engine.Actor', A, ViewTag)
	{		
		return A;		
	}	
	return;
}
