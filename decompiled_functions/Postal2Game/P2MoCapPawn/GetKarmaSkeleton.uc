Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetKarmaSkeleton'
function GetKarmaSkeleton()
{
	local @NULL checkg;

	// End:0x1E
	if(__NFUN_154__(int(CharacterType), int(0)))
	{
		skelname = 'Avg_Dude_Skel';		
	}
	else
	{
		// End:0x3C
		if(__NFUN_154__(int(CharacterType), int(3)))
		{
			skelname = 'Avg_Fem_Skel';			
		}
		else
		{
			// End:0x5A
			if(__NFUN_154__(int(CharacterType), int(2)))
			{
				skelname = 'Avg_Fat_Skel';				
			}
			else
			{
				// End:0x78
				if(__NFUN_154__(int(CharacterType), int(1)))
				{
					skelname = 'Avg_Big_Skel';					
				}
				else
				{
					// End:0x96
					if(__NFUN_154__(int(CharacterType), int(4)))
					{
						skelname = 'Avg_Mini_Skel';						
					}
					else
					{
						skelname = 'Avg_Dude_Skel';
						__NFUN_232__("GetKarmaSkeleton::unknown ragdoll skeleton");
					}
				}
			}
		}
	}
	// End:0x154
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x120
		foreach __NFUN_313__(Class'Postal2Game.P2Player', cont)
		{
			// End:0x11F
			if(__NFUN_119__(Viewport(cont.Player), none))
			{
				p2p = cont;
				// End:0x120
				break;
			}			
		}		
		// End:0x154
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_114__(KParams, none)))
		{
			KParams = p2p.GetNewRagdollSkel(self, skelname);
		}
	}
	return;
}
