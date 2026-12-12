Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x98
	if(__NFUN_130__(__NFUN_177__(Damage, float(0)), __NFUN_119__(Other, MyPawn)))
	{
		// End:0x8D
		if(__NFUN_119__(Other, none))
		{
			// End:0x6F
			if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), CatPawn(MyPawn).DervishAfterHurtFreq), CatPawn(MyPawn).IsCrazy()))
			{
				DervishThisPawn(FPSPawn(Other));				
			}
			else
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
