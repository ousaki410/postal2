Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.BuildTeam'
function BuildTeam()
{
	local @NULL CheckP;

	// End:0xFA
	if(__NFUN_130__(__NFUN_130__(__NFUN_123__(MyPawn.Gang, ""), __NFUN_123__(MyPawn.Gang, "None")), __NFUN_154__(Teammates.Length, 0)))
	{
		// End:0xF9
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
		{
			// End:0xF8
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)), SameGang(CheckP)))
			{
				Teammates.Insert(Teammates.Length, 1);
				Teammates[__NFUN_147__(Teammates.Length, 1)] = CheckP;
				// End:0xF8
				if(MyPawn.bTeamLeader)
				{
					// End:0xD9
					if(__NFUN_114__(LastP, none))
					{
						CheckP.MyLeader = MyPawn;						
					}
					else
					{
						CheckP.MyLeader = LastP;
					}
					LastP = CheckP;
				}
			}			
		}		
	}
	return;
}
