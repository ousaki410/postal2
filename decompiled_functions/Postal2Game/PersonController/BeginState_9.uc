Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchForViolence.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	Focus = InterestPawn;
	FocalPoint = DangerPos;
	UseReactivity = MyPawn.Reactivity;
	StateCount = 0;
	SayTime = 0.0000000;
	CurrentFloat = __NFUN_174__(__NFUN_195__(), 1.0000000);
	UseAttribute = float(__NFUN_167__(9));
	__NFUN_184__(UseAttribute, float(5));
	// End:0xB1
	if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_132__(__NFUN_176__(__NFUN_195__(), SwitchWeaponFreq), MyPawn.bGunCrazy)))
	{
		SwitchToBestWeapon();
	}
	return;
}
