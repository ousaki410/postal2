Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.DialogPriest.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lPriest_BlessYou);
	AddTo(lPriest_BlessYou, "WMaleDialog.wm_priest_godbless", 1);
	Clear(lGetDownMP);
	AddTo(lGetDownMP, "WMaleDialog.wm_priest_godbless", 1);
	AddTo(lGetDownMP, "WMaleDialog.wm_priest_peacebe", 1);
	Clear(lFollowMe);
	AddTo(lFollowMe, "WMaleDialog.wm_priest_comeoutmy", 1);
	Clear(lPriest_Confession1);
	AddTo(lPriest_Confession1, "WMaleDialog.wm_priest_didyoudrop", 1);
	Clear(lPriest_Confession2);
	AddTo(lPriest_Confession2, "WMaleDialog.wm_priest_thenyouare", 1);
	Clear(lPriest_Mumble);
	AddTo(lPriest_Mumble, "WMaleDialog.wm_priest_next", 1);
	Clear(lPriest_Next);
	AddTo(lPriest_Next, "WMaleDialog.wm_priest_next", 1);
	return;
}
