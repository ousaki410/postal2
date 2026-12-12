Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.CheckDLCDialog'
function CheckDLCDialog()
{
	local int i;

	__NFUN_231__(__NFUN_168__(string(self), "PLDialogCheck(): BEGIN"));
	bParadiseLost = true;
	i = 0;
	J0x2E:

	// End:0xCD [Loop If]
	if(__NFUN_150__(i, PLDialogPackages.Length))
	{
		Size = FileSize(__NFUN_112__("..\\Sounds\\", PLDialogPackages[i]));
		// End:0xC3
		if(__NFUN_152__(Size, 0))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_168__(string(self), "PLDialogCheck(): END Couldn't find PL Dialog Package "), PLDialogPackages[i]));
			bParadiseLost = false;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2E;
	}
	__NFUN_231__(__NFUN_168__(string(self), "PLDialogCheck(): SUCCESS! Found all PL Dialog Packages"));
	return;
}
