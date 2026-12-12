Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.PawnSeen'
function PawnSeen()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_129__(IsValidTarget(Other)))
	{
		return;
	}
	// End:0x4D
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Enemy, none), IsHoldingWeapon(Other)), __NFUN_129__(IsHoldingWeapon(Enemy))))
	{
		SetToAttackTarget(Other);		
	}
	else
	{
		// End:0x9A
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Enemy, none), IsCloserThanCurrentEnemy(Other)), __NFUN_129__(IsHoldingWeapon(Other))), __NFUN_129__(IsHoldingWeapon(Enemy))))
		{
			SetToAttackTarget(Other);			
		}
		else
		{
			// End:0xE3
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Enemy, none), IsCloserThanCurrentEnemy(Other)), IsHoldingWeapon(Other)), IsHoldingWeapon(Enemy)))
			{
				SetToAttackTarget(Other);				
			}
			else
			{
				// End:0xF9
				if(__NFUN_114__(Enemy, none))
				{
					SetToAttackTarget(Other);
				}
			}
		}
	}
	return;
}
