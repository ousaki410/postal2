Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.AudioMemSliderChanged'
function AudioMemSliderChanged()
{
	// End:0xBF
	if(bUpdate)
	{
		// End:0x49
		if(GetLevel().IsDemoBuild())
		{
			MessageBox(NoMemUseageTitle, NoMemUseageText, 2, 3, 3);
			AudioMemSlider.SetValue(0.0000000);			
		}
		else
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Dialog MemUsage"), string(__NFUN_174__(AudioMemSlider.GetValue(), float(1)))));
			P2GameInfo(GetPlayerOwner().Level.Game).SetDialogMemUsage();
		}
	}
	return;
}
