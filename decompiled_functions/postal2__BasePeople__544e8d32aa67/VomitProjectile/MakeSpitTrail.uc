Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.MakeSpitTrail'
function MakeSpitTrail()
{
	// End:0x7E
	if(__NFUN_130__(__NFUN_114__(SpitTrail, none), __NFUN_119__(TrailClass, none)))
	{
		// End:0x5C
		if(Level.Game.bIsSingleplayer)
		{
			SpitTrail = __NFUN_278__(TrailClass, Owner,, Location);
			SpitTrail.__NFUN_298__(self);			
		}
		else
		{
			SpitTrail = __NFUN_278__(TrailClass, self,, Location);
			SpitTrail.__NFUN_298__(self);
		}
	}
	return;
}
