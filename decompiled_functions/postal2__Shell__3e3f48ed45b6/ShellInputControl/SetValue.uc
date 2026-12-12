Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellInputControl.SetValue'
function SetValue()
{
	local int iInput;

	// End:0x1D8
	if(__NFUN_130__(__NFUN_153__(iInput, 0), __NFUN_150__(iInput, aInputs.Length)))
	{
		// End:0x100
		if(__NFUN_119__(Icon, none))
		{
			aInputs[iInput].SetValue("");
			aIcons[iInput].t = Icon;
			aIcons[iInput].R.X = 0;
			aIcons[iInput].R.Y = 0;
			aIcons[iInput].R.W = aIcons[iInput].t.USize;
			aIcons[iInput].R.H = aIcons[iInput].t.VSize;			
		}
		else
		{
			aInputs[iInput].SetValue(NewValue);
			aIcons[iInput].t = blank;
			aIcons[iInput].R.X = 0;
			aIcons[iInput].R.Y = 0;
			aIcons[iInput].R.W = aIcons[iInput].t.USize;
			aIcons[iInput].R.H = aIcons[iInput].t.VSize;
		}
	}
	return;
}
