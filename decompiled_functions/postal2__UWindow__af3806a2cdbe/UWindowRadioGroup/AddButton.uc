Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowRadioGroup.AddButton'
function AddButton()
{
	local @NULL Button;

	i = 0;
	J0x07:

	// End:0x39 [Loop If]
	if(__NFUN_150__(i, Buttons.Length))
	{
		// End:0x2F
		if(__NFUN_114__(Buttons[i], Button))
		{
			// [Explicit Break]
			goto J0x39;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x39:

	// End:0x66
	if(__NFUN_154__(i, Buttons.Length))
	{
		Buttons.Insert(i, 1);
		Buttons[i] = Button;
	}
	ButtonSelected(Button);
	return;
}
