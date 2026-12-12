Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.BeginState'
function BeginState()
{
	MyPawn.StopAcc();
	PrintThisState();
	SwitchToBestWeapon();
	// End:0x10C
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_119__(Enemy, Attacker)))
	{
		UseAttribute = MyPawn.Reactivity;
		// End:0xA3
		if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_533__(Attacker), __NFUN_130__(__NFUN_119__(MyPawn.LastDamageType, none), MyPawn.LastDamageType.default.bMeleeDamage))))
		{
			GotoStateSave('AssessAttacker');
			return;
		}
		CurrentDist = __NFUN_172__(__NFUN_225__(__NFUN_216__(LastAttackerPos, MyPawn.Location)), float(2048));
		CurrentFloat = 2048.0000000;
		SayTime = Say(MyPawn.myDialog.lAttacked);
		AskWhereAttackerIs(LastAttackerPos);
		StateCount = 0;		
	}
	else
	{
		GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
		return;
	}
	return;
}
