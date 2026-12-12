Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.CureGonorrhea'
function CureGonorrhea()
{
	local bool ReturnValue;

	myu = UrethraWeapon(MyUrethra);
	// End:0x56
	if(__NFUN_119__(myu, none))
	{
		p2p = P2Player(Controller);
		// End:0x45
		if(__NFUN_119__(p2p, none))
		{
			p2p.NotifyCuredGonorrhea();
		}
		myu.MakeCured();
		return true;
	}
	return false;
	return;
}
