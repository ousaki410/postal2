Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.WeaponFireAgain'
function WeaponFireAgain()
{
	local float RefireRate;

	// End:0xAE
	if(__NFUN_129__(Pawn.Weapon.IsFiring()))
	{
		// End:0x33
		if(__NFUN_114__(Target, none))
		{
			Target = Enemy;
		}
		// End:0xA3
		if(__NFUN_130__(__NFUN_129__(NeedToTurn(Target.Location)), Pawn.Weapon.CanAttack(Target)))
		{
			Focus = Target;
			bCanFire = true;
			return Pawn.Weapon.BotFire(bFinishedFire);			
		}
		else
		{
			bCanFire = false;
		}		
	}
	else
	{
		// End:0x116
		if(__NFUN_130__(bCanFire, __NFUN_176__(__NFUN_195__(), RefireRate)))
		{
			// End:0x116
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Target, none), __NFUN_114__(Focus, Target)), __NFUN_129__(Target.bDeleteMe)))
			{
				return Pawn.Weapon.BotFire(bFinishedFire);
			}
		}
	}
	StopFiring();
	return false;
	return;
}
