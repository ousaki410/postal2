Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellHSliderControl.UpdateText'
function UpdateText()
{
	local int iTokenPos;

	iTokenPos = __NFUN_126__(strFormat, "~1");
	// End:0x7E
	if(__NFUN_151__(iTokenPos, -1))
	{
		iTokenLen = __NFUN_125__("~1");
		strNewText = __NFUN_128__(strFormat, iTokenPos);
		strNewText = __NFUN_112__(strNewText, string(Value));
		strNewText = __NFUN_112__(strNewText, __NFUN_234__(strFormat, __NFUN_147__(__NFUN_125__(strFormat), __NFUN_146__(iTokenPos, iTokenLen))));		
	}
	else
	{
		strNewText = __NFUN_168__(strFormat, string(Value));
	}
	SetText(strNewText);
	return;
}
