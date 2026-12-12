Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamSwapMesh.Waiting.Timer'
simulated function Timer()
{
	local int i;

	// End:0x161
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x7A
		foreach __NFUN_313__(Class'Postal2Game.P2Player', p2p)
		{
			// End:0x79
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Viewport(p2p.Player), none), __NFUN_119__(p2p.GameReplicationInfo, none)), __NFUN_114__(GRI, none)))
			{
				GRI = p2p.GameReplicationInfo;
			}			
		}		
		// End:0x158
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(GRI, none), __NFUN_119__(GRI.Teams[0], none)), __NFUN_119__(GRI.Teams[1], none)), __NFUN_119__(MpTeamInfo(GRI.Teams[0]).TeamTexture, none)))
		{
			// End:0x10E
			if(bRed)
			{
				Skins[0] = MpTeamInfo(GRI.Teams[0]).TeamTexture;				
			}
			else
			{
				Skins[0] = MpTeamInfo(GRI.Teams[1]).TeamTexture;
			}
			// End:0x155
			if(__NFUN_155__(int(Level.NetMode), int(NM_ListenServer)))
			{
				RemoteRole = ROLE_DumbProxy;
			}			
		}
		else
		{
			__NFUN_280__(1.0000000, false);
		}
	}
	return;
}
