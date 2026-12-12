Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuDisconnectConfirmation.CreateMenuContents'
function CreateMenuContents()
{
	local array<@NULL> tmparray;

	TitleFont = 6;
	TitleAlign = 2;
	ItemFont = 6;
	ItemAlign = 2;
	AddTitle(LeaveGameText, TitleFont, TitleAlign);
	// End:0x8B
	if(__NFUN_154__(int(GetPlayerOwner().Level.NetMode), int(NM_ListenServer)))
	{
		VerifyLeaveControl = AddWrappedTextItem(tmparray, 150.0000000, 1, ItemAlign);
		VerifyLeaveControl.Text = EndGameExplainText;		
	}
	else
	{
		VerifyLeaveControl = AddWrappedTextItem(tmparray, 70.0000000, 1, ItemAlign);
		VerifyLeaveControl.Text = LeaveGameVerifyText;
	}
	TC.R = 155;
	TC.G = 155;
	TC.B = 155;
	TC.A = 255;
	VerifyLeaveControl.SetTextColor(TC);
	VerifyLeaveControl.bShadow = true;
	YesChoice = AddChoice(YesText, "", ItemFont, ItemAlign, false);
	BackChoice = AddChoice(NoText, "", ItemFont, ItemAlign, true);
	return;
}
