Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorExclude.ExternalDragOver'
function ExternalDragOver()
{
	local @NULL ExternalControl;

	// End:0x2C
	if(__NFUN_132__(__NFUN_119__(ExternalControl.OwnerWindow, OwnerWindow), __NFUN_114__(UMenuMutatorInclude(ExternalControl), none)))
	{
		return false;
	}
	// End:0x4C
	if(super(UWindowListBox).ExternalDragOver(ExternalControl, X, Y))
	{
		Sort();
		return true;
	}
	return false;
	return;
}
