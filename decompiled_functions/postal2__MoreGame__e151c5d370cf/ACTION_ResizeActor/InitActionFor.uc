Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_ResizeActor.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x54
	foreach C.__NFUN_313__(Class'Engine.Actor', A, ActorTag)
	{
		Helper = C.__NFUN_278__(Class'MoreGame.ResizeHelper');
		Helper.Setup(A, ResizePct, ResizeTime);		
	}	
	return false;
	return;
}
