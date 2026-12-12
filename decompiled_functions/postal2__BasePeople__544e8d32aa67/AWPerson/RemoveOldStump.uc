Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.RemoveOldStump'
static function RemoveOldStump()
{
	local int checkindex;

	i = 0;
	J0x07:

	// End:0xA1 [Loop If]
	if(__NFUN_150__(i, usepawn.Stumps.Length))
	{
		// End:0x97
		if(__NFUN_130__(__NFUN_119__(usepawn.Stumps[i], none), __NFUN_154__(int(usepawn.Stumps[i].stumpindex), checkindex)))
		{
			usestump = usepawn.Stumps[i];
			usepawn.Stumps.Remove(i, 1);
			// [Explicit Break]
			goto J0xA1;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xA1:

	// End:0xD9
	if(__NFUN_130__(__NFUN_130__(bDestroyStump, __NFUN_119__(usestump, none)), __NFUN_129__(usestump.bDeleteMe)))
	{
		usestump.__NFUN_279__();
	}
	return;
}
