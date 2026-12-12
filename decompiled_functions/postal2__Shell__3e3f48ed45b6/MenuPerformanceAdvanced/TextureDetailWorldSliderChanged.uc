Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.TextureDetailWorldSliderChanged'
function TextureDetailWorldSliderChanged()
{
	local bool bDontSet;

	// End:0x159
	if(bUpdate)
	{
		// End:0x66
		if(GetLevel().IsDemoBuild())
		{
			// End:0x66
			if(__NFUN_177__(TextureDetailWorldSlider.GetValue(), float(2)))
			{
				MessageBox(LimitTexturesTitle, LimitTexturesText, 2, 3, 3);
				TextureDetailWorldSlider.SetValue(2.0000000);
				bDontSet = true;
			}
		}
		// End:0x159
		if(__NFUN_129__(bDontSet))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailWorld"), DetailValToName(int(TextureDetailWorldSlider.GetValue()))));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailTerrain"), DetailValToName(int(TextureDetailWorldSlider.GetValue()))));
			GetPlayerOwner().ConsoleCommand("flush");
		}
	}
	return;
}
