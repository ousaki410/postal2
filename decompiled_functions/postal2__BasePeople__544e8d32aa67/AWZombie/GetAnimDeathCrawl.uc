Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.GetAnimDeathCrawl'
simulated function GetAnimDeathCrawl()
{
	local name ReturnValue;

	// End:0x52
	if(__NFUN_132__(__NFUN_176__(__NFUN_195__(), 0.5000000), __NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicZombies())))
	{
		return 'z_crawl';		
	}
	else
	{
		return 'z_crawl_alt';
	}
	return;
}
