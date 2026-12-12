Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.TakeStrengthFromHero'
function TakeStrengthFromHero()
{
	local bool bBigZap;

	// End:0x29
	if(__NFUN_119__(LambController(Controller), none))
	{
		myhero = LambController(Controller).Hero;
	}
	// End:0xF0
	if(__NFUN_119__(myhero, none))
	{
		// End:0x98
		if(bBigZap)
		{
			// End:0x95
			if(__NFUN_119__(zfzapclass, none))
			{
				zfzap = __NFUN_278__(zfzapclass, myhero,, Location);
				zfzap.SetEndPoint(__NFUN_213__(2.5000000, __NFUN_216__(myhero.Location, zfzap.Location)));
			}			
		}
		else
		{
			// End:0xF0
			if(__NFUN_119__(zfzapminiclass, none))
			{
				zfzap = __NFUN_278__(zfzapminiclass, myhero,, Location);
				zfzap.SetEndPoint(__NFUN_213__(2.5000000, __NFUN_216__(myhero.Location, zfzap.Location)));
			}
		}
	}
	return;
}
