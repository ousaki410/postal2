Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.DetailValToName'
function DetailValToName()
{
	local int val;

	// End:0x29
	if(__NFUN_130__(__NFUN_153__(val, 0), __NFUN_152__(val, astrTextureDetailNames.Length)))
	{
		return astrTextureDetailNames[val];
	}
	__NFUN_232__(__NFUN_112__("DetailValToName(): invalid value: ", string(val)));
	return astrTextureDetailNames[c_iTextureIndexForInvalidVal];
	return;
}
