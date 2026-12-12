Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckWeaponReady'
function CheckWeaponReady()
{
	local byte StateChange;

	p2weap = P2Weapon(MyPawn.Weapon);
	// End:0xB3
	if(__NFUN_132__(__NFUN_129__(MyPawn.bHasViolentWeapon), __NFUN_114__(p2weap, none)))
	{
		PrintStateError(__NFUN_112__(__NFUN_112__(__NFUN_112__(" I came here without a violent weapon! ", string(MyPawn.Weapon)), " came from old state "), string(MyOldState)));
		StateChange = 1;
		GotoStateSave('KickAttacker');		
	}
	else
	{
		// End:0xFC
		if(__NFUN_130__(__NFUN_130__(p2weap.bMeleeWeapon, __NFUN_119__(Attacker, none)), Attacker.bIsDeathCrawling))
		{
			StateChange = 1;
			GotoStateSave('KickAttacker');			
		}
		else
		{
			// End:0x140
			if(__NFUN_132__(__NFUN_154__(int(p2weap.ViolenceRank), 0), __NFUN_129__(p2weap.IsIdle())))
			{
				StateChange = 1;
				GotoStateSave('ShootAtAttacker', 'WaitForWeapon');
			}
		}
	}
	return;
}
