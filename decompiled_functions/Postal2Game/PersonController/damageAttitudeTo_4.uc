Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WaitToAttack.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(Other, Pawn)), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0x79
	if(__NFUN_132__(SameGang(FPSPawn(Other)), __NFUN_130__(FPSPawn(Other).bPlayer, MyPawn.bPlayerIsFriend)))
	{
		PerformStrategicMoves(true);
		return;		
	}
	else
	{
		// End:0xAC
		if(__NFUN_130__(__NFUN_119__(MyPawn.MyBodyFire, none), __NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.OnFireDamage')))
		{
			return;			
		}
		else
		{
			GotoStateSave('AttackedWhileAttacking');
			return;
		}
	}
	return;
}
