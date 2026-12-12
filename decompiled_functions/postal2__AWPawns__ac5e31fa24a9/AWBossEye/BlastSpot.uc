Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBossEye.BlastSpot'
function BlastSpot()
{
	local @NULL HitLoc;

	// End:0x79
	if(__NFUN_119__(dblastclass, none))
	{
		// End:0x44
		if(__NFUN_130__(__NFUN_258__(dtype, Class'BaseFX.ExplodedDamage'), __NFUN_119__(dblastexplclass, none)))
		{
			dblast = __NFUN_278__(dblastexplclass, Owner,, HitLoc);			
		}
		else
		{
			dblast = __NFUN_278__(dblastclass, Owner,, HitLoc);
		}
		dblast.__NFUN_264__(BlastBlockSound, 1,,,, GenPitch());
	}
	return;
}
