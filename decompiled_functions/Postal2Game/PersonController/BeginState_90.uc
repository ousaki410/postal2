Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchAttackerHighUp.BeginState'
function BeginState()
{
	super.BeginState();
	UseAttribute = __NFUN_174__(2.0000000, __NFUN_171__(__NFUN_195__(), 2.0000000));
	CurrentFloat = 0.0000000;
	StateCount = __NFUN_146__(__NFUN_167__(3), 3);
	SwitchToBestWeapon();
	Focus = Attacker;
	return;
}
