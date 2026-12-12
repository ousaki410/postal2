Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.KickAttacker.CheckWeaponReady'
function CheckWeaponReady()
{
	local byte StateChange;

	p2weap = P2Weapon(Pawn.Weapon);
	// End:0x61
	if(__NFUN_130__(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_119__(Attacker, none)), __NFUN_129__(Attacker.bIsDeathCrawling)))
	{
		StateChange = 1;
		GotoStateSave('ShootAtAttacker');
	}
	return;
}
