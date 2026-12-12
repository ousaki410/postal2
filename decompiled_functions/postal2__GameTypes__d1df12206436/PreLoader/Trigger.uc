Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.PreLoader.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x6F
	if(__NFUN_129__(bTriggered))
	{
		i = 0;
		J0x12:

		// End:0x67 [Loop If]
		if(__NFUN_150__(i, TrigLoads.Length))
		{
			// End:0x5D
			if(__NFUN_114__(DynamicLoadObject(TrigLoads[i], Class'Core.Object'), none))
			{
				__NFUN_232__(__NFUN_112__("Couldn't load ", TrigLoads[i]));
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
		bTriggered = true;
	}
	return;
}
