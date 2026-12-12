Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCTextArea.AddText'
function AddText()
{
	local string Text;

	ReplaceText(Text, __NFUN_236__(2), "");
	ReplaceText(Text, __NFUN_236__(15), "");
	ReplaceText(Text, __NFUN_236__(22), "");
	ReplaceText(Text, __NFUN_236__(31), "");
	i = __NFUN_126__(Text, __NFUN_236__(3));
	J0x55:

	// End:0xF7 [Loop If]
	if(__NFUN_155__(i, -1))
	{
		j = 1;
		J0x6B:

		// End:0xBC [Loop If]
		if(__NFUN_130__(__NFUN_150__(__NFUN_146__(i, j), __NFUN_125__(Text)), __NFUN_155__(__NFUN_126__("0123456789,", __NFUN_127__(Text, __NFUN_146__(i, j), 1)), -1)))
		{
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x6B;
		}
		Text = __NFUN_112__(__NFUN_128__(Text, i), __NFUN_127__(Text, __NFUN_146__(i, j)));
		i = __NFUN_126__(Text, __NFUN_236__(3));
		// [Loop Continue]
		goto J0x55;
	}
	R = super(UWindowDynamicTextArea).AddText(Text);
	UBrowserIRCPageBase(OwnerWindow).AddedText();
	return R;
	return;
}
