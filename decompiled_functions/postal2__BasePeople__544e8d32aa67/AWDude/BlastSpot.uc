Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.BlastSpot'
function BlastSpot()
{
	local @NULL HitLoc;

	// End:0x98
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(dblastclass, none), __NFUN_129__(__NFUN_258__(dtype, Class'BaseFX.AnthDamage'))), __NFUN_129__(__NFUN_258__(dtype, Class'BaseFX.BurnedDamage'))))
	{
		// End:0x6C
		if(__NFUN_130__(__NFUN_258__(dtype, Class'BaseFX.ExplodedDamage'), __NFUN_119__(dblastexplclass, none)))
		{
			dblast = __NFUN_278__(dblastexplclass, Owner,, HitLoc);			
		}
		else
		{
			dblast = __NFUN_278__(dblastclass, Owner,, HitLoc);
		}
		dblast.__NFUN_264__(BlastBlockSound, 1);
	}
	return;
}
