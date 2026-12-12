Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellInputControl.SetInputBackColor'
function SetInputBackColor()
{
	local int iInput;

	// End:0x4D
	if(__NFUN_154__(iInput, -1))
	{
		iIter = 0;
		J0x16:

		// End:0x4A [Loop If]
		if(__NFUN_150__(iIter, aInputs.Length))
		{
			aInputs[iIter].SetBackColor(NewColor);
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0x16;
		}		
	}
	else
	{
		// End:0x84
		if(__NFUN_130__(__NFUN_153__(iInput, 0), __NFUN_150__(iInput, aInputs.Length)))
		{
			aInputs[iInput].SetBackColor(NewColor);
		}
	}
	return;
}
