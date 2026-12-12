Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MountedWeaponHitSmoke.RandomizeStart'
simulated function RandomizeStart()
{
	Emitters[0].LifetimeRange.Max = __NFUN_172__(__NFUN_174__(__NFUN_171__(timemax, __NFUN_195__()), timediv), timediv);
	Emitters[0].LifetimeRange.Min = __NFUN_171__(Emitters[0].LifetimeRange.Max, timeminratio);
	return;
}
