Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.BotFire'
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
	// End:0x62
	if(__NFUN_129__(RepeatFire()))
	{
		global.ServerFire();		
	}
	else
	{
		// End:0xA2
		if(__NFUN_176__(StopFiringTime, __NFUN_174__(Level.TimeSeconds, 0.3000000)))
		{
			StopFiringTime = __NFUN_174__(Level.TimeSeconds, 0.6000000);
			global.ServerRapidFire();
		}
	}
	return true;
	return;
}
