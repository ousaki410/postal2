Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(Other, Pawn)), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0xB3
	if(__NFUN_129__(__NFUN_132__(SameGang(FPSPawn(Other)), __NFUN_130__(FPSPawn(Other).bPlayer, MyPawn.bPlayerIsFriend))))
	{
		SetAttacker(FPSPawn(Other));
		GetAngryFromDamage(Damage);
		MakeMoreAlert();
		Say(MyPawn.myDialog.lGotHit);
		BeginState();
	}
	return;
}
