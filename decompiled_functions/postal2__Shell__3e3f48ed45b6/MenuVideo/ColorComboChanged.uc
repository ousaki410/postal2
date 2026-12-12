Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.ColorComboChanged'
function ColorComboChanged()
{
	// End:0x9D
	if(bUpdate)
	{
		SafeDepth = GetPlayerOwner().ConsoleCommand("GetCurrentColorDepth");
		// End:0x5D
		if(__NFUN_122__(ColorCombo.GetValue(), ColorSettings[0]))
		{
			NewDepth = "16";			
		}
		else
		{
			NewDepth = "32";
		}
		// End:0x9D
		if(__NFUN_123__(NewDepth, SafeDepth))
		{
			// End:0x92
			if(__NFUN_130__(__NFUN_122__(NewDepth, "16"), bAsk))
			{				
			}
			else
			{
				TryColorDepth(NewDepth);
			}
		}
	}
	return;
}
