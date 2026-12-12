Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBossEye.ZapActor'
function ZapActor()
{
	local @NULL Other;

	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(LauncherProjectile(Other), none), __NFUN_119__(PlagueProjectile(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
	{
		BlastSpot(Other.Location, BigProjHitDamageClass);		
	}
	else
	{
		BlastSpot(Other.Location, ProjHitDamageClass);
	}
	// End:0xBD
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(MacheteProjectile(Other), none), __NFUN_119__(SledgeProjectile(Other), none)), __NFUN_119__(ScytheProjectile(Other), none)))
	{
		Other.HitWall(__NFUN_211__(__NFUN_226__(Velocity)), Owner);		
	}
	else
	{
		Other.__NFUN_279__();
	}
	return;
}
