Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BigMcWillis.GetKarmaSkeleton'
function GetKarmaSkeleton()
{
	local @NULL checkg;

	skelname = 'McwillisRagdoll';
	// End:0x90
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x5C
		foreach __NFUN_313__(Class'Postal2Game.P2Player', cont)
		{
			// End:0x5B
			if(__NFUN_119__(Viewport(cont.Player), none))
			{
				p2p = cont;
				// End:0x5C
				break;
			}			
		}		
		// End:0x90
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_114__(KParams, none)))
		{
			KParams = p2p.GetNewRagdollSkel(self, skelname);
		}
	}
	return;
}
