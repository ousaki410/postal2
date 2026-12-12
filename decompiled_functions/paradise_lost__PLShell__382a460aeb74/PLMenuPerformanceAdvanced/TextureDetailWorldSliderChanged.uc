Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuPerformanceAdvanced.TextureDetailWorldSliderChanged'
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
