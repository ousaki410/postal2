Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.BotFire'
function BotFire()
{
	local bool bFinished;

	// End:0x1A
	if(__NFUN_130__(__NFUN_129__(bFinished), __NFUN_129__(IsIdle())))
	{
		return false;
	}
	Instigator.Controller.bFire = 1;
	Instigator.Controller.bAltFire = 0;
	Fire(1.0000000);
	return true;
	return;
}
