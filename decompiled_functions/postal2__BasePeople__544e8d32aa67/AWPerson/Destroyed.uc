Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.Destroyed'
simulated function Destroyed()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x44 [Loop If]
	if(__NFUN_150__(i, Stumps.Length))
	{
		// End:0x3A
		if(__NFUN_119__(Stumps[i], none))
		{
			Stumps[i].__NFUN_279__();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Stumps.Remove(0, Stumps.Length);
	super.Destroyed();
	return;
}
