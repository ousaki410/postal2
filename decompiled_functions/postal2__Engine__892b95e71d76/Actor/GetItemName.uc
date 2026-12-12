Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Actor.GetItemName'
function GetItemName()
{
	local string FullName;

	pos = __NFUN_126__(FullName, ".");
	J0x10:

	// End:0x50 [Loop If]
	if(__NFUN_155__(pos, -1))
	{
		FullName = __NFUN_234__(FullName, __NFUN_147__(__NFUN_147__(__NFUN_125__(FullName), pos), 1));
		pos = __NFUN_126__(FullName, ".");
		// [Loop Continue]
		goto J0x10;
	}
	return FullName;
	return;
}
