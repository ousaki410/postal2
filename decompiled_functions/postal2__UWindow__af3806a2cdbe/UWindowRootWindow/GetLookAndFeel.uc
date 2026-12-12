Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRootWindow.GetLookAndFeel'
function GetLookAndFeel()
{
	local string LFClassName;

	LFClass = Class<UWindowLookAndFeel>(DynamicLoadObject(LFClassName, Class'Core.Class'));
	i = 0;
	J0x22:

	// End:0xA9 [Loop If]
	if(__NFUN_150__(i, 20))
	{
		// End:0x75
		if(__NFUN_114__(LooksAndFeels[i], none))
		{
			LooksAndFeels[i] = new LFClass;
			LooksAndFeels[i].Setup();
			return LooksAndFeels[i];
		}
		// End:0x9F
		if(__NFUN_114__(LooksAndFeels[i].Class, LFClass))
		{
			return LooksAndFeels[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x22;
	}
	__NFUN_231__("Out of LookAndFeel array space!!");
	return none;
	return;
}
