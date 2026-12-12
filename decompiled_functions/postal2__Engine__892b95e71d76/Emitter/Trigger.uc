Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Emitter.Trigger'
function Trigger()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x5F [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		// End:0x55
		if(__NFUN_119__(Emitters[i], none))
		{
			Emitters[i].Disabled = __NFUN_129__(Emitters[i].Disabled);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
