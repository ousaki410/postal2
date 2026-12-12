Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.SplitName'
static function SplitName()
{
	local string FullName;

	ItemName = FullName;
	pos = __NFUN_126__(ItemName, ".");
	J0x1B:

	// End:0x5B [Loop If]
	if(__NFUN_155__(pos, -1))
	{
		ItemName = __NFUN_234__(ItemName, __NFUN_147__(__NFUN_147__(__NFUN_125__(ItemName), pos), 1));
		pos = __NFUN_126__(ItemName, ".");
		// [Loop Continue]
		goto J0x1B;
	}
	PackageName = __NFUN_128__(FullName, __NFUN_147__(__NFUN_147__(__NFUN_125__(FullName), __NFUN_125__(ItemName)), 1));
	return;
}
