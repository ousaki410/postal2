Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.FlameWeapon.BotFire'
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
	bBotFiring = true;
	bBotDone = false;
	Fire(1.0000000);
	return true;
	return;
}
