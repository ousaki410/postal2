Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyReleaseVolume.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x4B
	if(__NFUN_130__(__NFUN_255__(ExitPathNodeTag, 'None'), __NFUN_255__(ExitPathNodeTag, 'None')))
	{
		// End:0x4A
		foreach __NFUN_304__(Class'Engine.PathNode', ExitPathNode, ExitPathNodeTag)
		{
			// End:0x49
			if(__NFUN_119__(ExitPathNode, none))
			{
				// End:0x4A
				break;
			}			
		}		
	}
	return;
}
