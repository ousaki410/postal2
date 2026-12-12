Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MilitaryController.BuildTeam'
function BuildTeam()
{
	local @NULL CheckP;

	// End:0x142
	if(__NFUN_130__(__NFUN_130__(__NFUN_123__(MyPawn.Gang, ""), __NFUN_123__(MyPawn.Gang, "None")), __NFUN_154__(Teammates.Length, 0)))
	{
		// End:0x141
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
		{
			// End:0x140
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)), SameGang(CheckP)))
			{
				Teammates.Insert(Teammates.Length, 1);
				Teammates[__NFUN_147__(Teammates.Length, 1)] = CheckP;
				// End:0x140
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
					__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(MyPawn), " setting "), string(CheckP)), " to have leader of "), string(CheckP.MyLeader)));
					LastP = CheckP;
				}
			}			
		}		
	}
	return;
}
