Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.RemoveBinding'
function RemoveBinding()
{
	local @NULL bind;

	bChanged = false;
	iKey = 0;
	J0x0F:

	// End:0x8D [Loop If]
	if(__NFUN_150__(iKey, bind.aiKeys.Length))
	{
		// End:0x83
		if(__NFUN_154__(bind.aiKeys[iKey], int(Key)))
		{
			ClearKey(bind.astrKeys[iKey], bind.aiKeys[iKey]);
			SetKey(bind, -1, iKey);
			bChanged = true;
		}
		__NFUN_165__(iKey);
		// [Loop Continue]
		goto J0x0F;
	}
	// End:0xA1
	if(bChanged)
	{
		ShowKeyStrs(bind);
	}
	return;
}
