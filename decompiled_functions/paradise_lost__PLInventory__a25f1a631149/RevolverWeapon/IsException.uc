Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.IsException'
function IsException()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x3D [Loop If]
	if(__NFUN_150__(i, ExceptionClassNames.Length))
	{
		// End:0x33
		if(Other.__NFUN_303__(ExceptionClassNames[i]))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
