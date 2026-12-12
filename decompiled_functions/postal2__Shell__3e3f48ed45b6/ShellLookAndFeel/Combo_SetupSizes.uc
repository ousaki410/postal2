Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Combo_SetupSizes'
function Combo_SetupSizes()
{
	local @NULL W;

	C.Font = W.Root.Fonts[W.Font];
	W.TextSize(C, W.Text, tW, tH);
	switch(W.Align)
	{
		// End:0xBA
		case 0:
			W.EditAreaDrawX = __NFUN_175__(W.WinWidth, W.EditBoxWidth);
			W.TextX = 0.0000000;
			// End:0x162
			break;
		// End:0xFA
		case 1:
			W.EditAreaDrawX = 0.0000000;
			W.TextX = __NFUN_175__(W.WinWidth, tW);
			// End:0x162
			break;
		// End:0x15F
		case 2:
			W.EditAreaDrawX = __NFUN_172__(__NFUN_175__(W.WinWidth, W.EditBoxWidth), float(2));
			W.TextX = __NFUN_172__(__NFUN_175__(W.WinWidth, tW), float(2));
			// End:0x162
			break;
		// End:0xFFFF
		default:
			break;
	}
	W.EditAreaDrawY = __NFUN_174__(__NFUN_172__(W.EditBoxHeightReduction, float(2)), float(1));
	W.TextY = __NFUN_172__(__NFUN_175__(W.WinHeight, tH), float(2));
	W.EditBox.WinWidth = __NFUN_175__(__NFUN_175__(__NFUN_175__(W.EditBoxWidth, float(MiscBevelL[2].W)), float(MiscBevelR[2].W)), W.ButtonWidth);
	W.EditBox.WinHeight = __NFUN_175__(__NFUN_175__(__NFUN_175__(W.WinHeight, W.EditBoxHeightReduction), float(MiscBevelT[2].H)), float(MiscBevelB[2].H));
	W.EditBox.WinLeft = __NFUN_174__(W.EditAreaDrawX, float(MiscBevelL[2].W));
	W.EditBox.WinTop = __NFUN_174__(__NFUN_174__(__NFUN_172__(W.EditBoxHeightReduction, float(2)), float(1)), float(MiscBevelT[2].H));
	W.Button.WinTop = W.EditBox.WinTop;
	W.Button.WinLeft = __NFUN_175__(__NFUN_175__(W.WinWidth, W.ButtonWidth), float(MiscBevelR[2].W));
	W.Button.WinHeight = W.EditBox.WinHeight;
	// End:0x60D
	if(W.bButtons)
	{
		__NFUN_185__(W.EditBox.WinWidth, float(__NFUN_146__(SBLeftUp.W, SBRightUp.W)));
		__NFUN_185__(W.Button.WinLeft, float(__NFUN_146__(SBLeftUp.W, SBRightUp.W)));
		W.Button.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_175__(__NFUN_175__(__NFUN_175__(W.WinWidth, float(ComboBtnUp.W)), float(MiscBevelR[2].W)), float(SBLeftUp.W)), float(SBRightUp.W)), float(10));
		W.LeftButton.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_175__(__NFUN_175__(W.WinWidth, float(MiscBevelR[2].W)), float(SBLeftUp.W)), float(SBRightUp.W)), float(6));
		W.LeftButton.WinTop = W.EditBox.WinTop;
		W.RightButton.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_175__(W.WinWidth, float(MiscBevelR[2].W)), float(SBRightUp.W)), float(3));
		W.RightButton.WinTop = W.EditBox.WinTop;
		W.LeftButton.WinWidth = float(__NFUN_146__(SBLeftUp.W, 3));
		W.LeftButton.WinHeight = W.EditBox.WinHeight;
		W.RightButton.WinWidth = float(__NFUN_146__(SBRightUp.W, 3));
		W.RightButton.WinHeight = W.EditBox.WinHeight;
	}
	return;
}
