Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Checkbox_SetupSizes'
function Checkbox_SetupSizes()
{
	local @NULL W;

	W.TextSize(C, W.Text, tW, tH);
	switch(W.Align)
	{
		// End:0x7B
		case 0:
			W.ImageX = __NFUN_175__(W.WinWidth, float(13));
			W.TextX = 0.0000000;
			// End:0x192
			break;
		// End:0xBB
		case 1:
			W.ImageX = 0.0000000;
			W.TextX = __NFUN_175__(W.WinWidth, tW);
			// End:0x192
			break;
		// End:0x116
		case 2:
			W.ImageX = __NFUN_172__(__NFUN_175__(W.WinWidth, float(16)), float(2));
			W.TextX = __NFUN_172__(__NFUN_175__(W.WinWidth, tW), float(2));
			// End:0x192
			break;
		// End:0x15F
		case 3:
			W.ImageX = __NFUN_175__(W.WinWidth, W.CheckBoxAreaW);
			W.TextX = 0.0000000;
			// End:0x192
			break;
		// End:0x18F
		case 4:
			W.ImageX = 0.0000000;
			W.TextX = 18.0000000;
			// End:0x192
			break;
		// End:0xFFFF
		default:
			break;
	}
	W.ImageY = __NFUN_172__(__NFUN_175__(W.WinHeight, float(16)), float(2));
	W.TextY = __NFUN_172__(__NFUN_175__(W.WinHeight, tH), float(2));
	// End:0x24A
	if(W.bChecked)
	{
		W.UpTexture = Texture'P2LookAndFeel.b_masked_ChkChecked';
		W.DownTexture = Texture'P2LookAndFeel.b_masked_ChkChecked';
		W.OverTexture = Texture'P2LookAndFeel.b_masked_ChkChecked';
		W.DisabledTexture = Texture'P2LookAndFeel.b_masked_ChkCheckedDisabled';		
	}
	else
	{
		W.UpTexture = Texture'P2LookAndFeel.b_masked_ChkUnChecked';
		W.DownTexture = Texture'P2LookAndFeel.b_masked_ChkUnChecked';
		W.OverTexture = Texture'P2LookAndFeel.b_masked_ChkUnChecked';
		W.DisabledTexture = Texture'P2LookAndFeel.b_masked_ChkUnCheckedDisabled';
	}
	return;
}
