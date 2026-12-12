Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.DialogGeneric.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lApplauding);
	AddTo(lApplauding, "WFemaleDialog.wf_clap", 1);
	Clear(lProtest_Church);
	AddTo(lProtest_Church, "Protestors.wm_protest_church", 1);
	Clear(lProtest_Labs);
	AddTo(lProtest_Labs, "Protestors.wm_protest_lab1", 1);
	Clear(lProtest_Books);
	AddTo(lProtest_Books, "Protestors.wm_protest_library1", 1);
	Clear(lProtest_Meat);
	AddTo(lProtest_Meat, "Protestors.wm_protest_meat1", 1);
	Clear(lProtest_Games);
	AddTo(lProtest_Games, "Protestors.wm_protest_rws1", 1);
	return;
}
