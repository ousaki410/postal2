Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RecognizeAttacker.PickOutAttacker'
function PickOutAttacker()
{
	local @NULL Other;

	Focus = VisuallyFindPawn(Other, CheckLoc);
	// End:0x2C
	if(__NFUN_114__(Focus, none))
	{
		Focus = InterestPawn2;
	}
	usepawn = FPSPawn(Focus);
	// End:0xBC
	if(__NFUN_119__(P2Pawn(usepawn), none))
	{
		// End:0x5D
		if(FriendWithMe(usepawn))
		{			
		}
		else
		{
			// End:0xBC
			if(__NFUN_130__(__NFUN_119__(usepawn.Weapon, none), __NFUN_132__(__NFUN_151__(int(P2Weapon(usepawn.Weapon).ViolenceRank), 0), __NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.KickingDamage'))))
			{
				SetAttacker(usepawn);
			}
		}
	}
	return;
}
