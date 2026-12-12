Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.DetermineClothing'
function DetermineClothing()
{
	local string CheckName;

	pos = __NFUN_126__(CheckName, string('_Pants'));
	// End:0x27
	if(__NFUN_151__(pos, 0))
	{
		bPants = true;
	}
	pos = __NFUN_126__(CheckName, string('_Big'));
	// End:0x7A
	if(__NFUN_151__(pos, 0))
	{
		bBig = true;
		// End:0x64
		if(__NFUN_119__(LimbBigClass, none))
		{
			LimbClass = LimbBigClass;
		}
		// End:0x7A
		if(__NFUN_119__(StumpBigClass, none))
		{
			StumpClass = StumpBigClass;
		}
	}
	pos = __NFUN_126__(CheckName, string('_Skirt'));
	// End:0xA1
	if(__NFUN_151__(pos, 0))
	{
		bSkirt = true;
	}
	return;
}
