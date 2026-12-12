Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0xA3
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_177__(Damage, float(0))))
	{
		// End:0x4E
		if(__NFUN_119__(MyProtestInfo, none))
		{
			MyProtestInfo.DisruptGroup(self, P2Pawn(Other), P2Pawn(Other));
		}
		// End:0xA3
		if(__NFUN_114__(Attacker, none))
		{
			SetAttacker(FPSPawn(Other));
			// End:0x98
			if(MyPawn.bElephantNoRearUp)
			{
				MyPawn.PlayAngrySound();
				GotoStateSave('Trumpet');				
			}
			else
			{
				GotoStateSave('Rearup');
			}
		}
	}
	return;
}
