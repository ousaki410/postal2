Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.CrackolaTrigger.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x62
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bTriggered), __NFUN_119__(Pawn(Other), none)), __NFUN_119__(P2Player(Pawn(Other).Controller), none)))
	{
		// End:0x62
		if(__NFUN_114__(MyUseTrigger, none))
		{
			MyUseTrigger = __NFUN_278__(UseTriggerClass,,, self.Location);
		}
	}
	return;
}
