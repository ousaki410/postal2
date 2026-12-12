Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.GiveBackRagdoll'
function GiveBackRagdoll()
{
	local @NULL p2p;

	// End:0x6D
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x51
		foreach __NFUN_313__(Class'Postal2Game.P2Player', cont)
		{
			// End:0x50
			if(__NFUN_119__(Viewport(cont.Player), none))
			{
				p2p = cont;
				// End:0x51
				break;
			}			
		}		
		// End:0x6D
		if(__NFUN_119__(p2p, none))
		{
			p2p.GiveBackRagdollSkel(self);
		}
	}
	return;
}
