Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSliderControl.SetValue'
function SetValue()
{
	local float NewValue;

	OldValue = Value;
	Value = CheckValue(NewValue);
	// End:0x40
	if(__NFUN_130__(__NFUN_181__(Value, OldValue), __NFUN_129__(bNoNotify)))
	{
		Notify(1);
	}
	return;
}
