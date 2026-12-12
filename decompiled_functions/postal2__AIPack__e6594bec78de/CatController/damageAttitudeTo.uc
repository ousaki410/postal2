Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x5D
	if(__NFUN_130__(__NFUN_177__(Damage, float(0)), __NFUN_119__(Other, MyPawn)))
	{
		// End:0x52
		if(__NFUN_119__(Other, none))
		{
			// End:0x4F
			if(__NFUN_114__(Attacker, none))
			{
				SetAttacker(FPSPawn(Other));
				GotoStateSave('RunAway');
			}			
		}
		else
		{
			GotoStateSave('RunAway');
		}
	}
	return;
}
