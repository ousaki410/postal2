Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.DialogVinceLocalized.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lVince_Greeting);
	AddTo(lVince_Greeting, "VinceDialog.vince_ayyy", 1);
	AddTo(lVince_Greeting, "VinceDialog.vince_whatsup", 1);
	Clear(lPositiveResponse);
	AddTo(lPositiveResponse, "VinceDialog.vince_sure", 1);
	Clear(lNegativeResponse);
	AddTo(lNegativeResponse, "VinceDialog.vince_nah", 1);
	AddTo(lNegativeResponse, "VinceDialog.vince_idontthinkso", 1);
	Clear(lVince_Fired);
	AddTo(lVince_Fired, "VinceDialog.vince_nothingpersonal", 1);
	Clear(lVince_GetCheck);
	AddTo(lVince_GetCheck, "VinceDialog.vince_getcheck", 1);
	Clear(lVince_Insults);
	AddTo(lVince_Insults, "VinceDialog.vince_stillaposition", 1);
	AddTo(lVince_Insults, "VinceDialog.vince_somebodystole", 1);
	AddTo(lVince_Insults, "VinceDialog.vince_youstillhere", 1);
	Clear(lGreeting);
	AddTo(lGreeting, "VinceDialog.vince_ayyy", 1);
	AddTo(lGreeting, "VinceDialog.vince_whatsup", 1);
	Clear(lHotGreeting);
	AddTo(lHotGreeting, "VinceDialog.vince_ayyy", 1);
	AddTo(lHotGreeting, "VinceDialog.vince_whatsup", 1);
	Clear(lNo);
	AddTo(lNo, "VinceDialog.vince_nah", 1);
	AddTo(lNo, "VinceDialog.vince_idontthinkso", 1);
	Clear(lYes);
	AddTo(lYes, "VinceDialog.vince_sure", 1);
	Clear(lThanks);
	AddTo(lThanks, "VinceDialog.vince_positive1", 1);
	AddTo(lThanks, "VinceDialog.vince_positive2", 1);
	Clear(lGetDownMP);
	AddTo(lGetDownMP, "VinceDialog.vince_stillaposition", 1);
	AddTo(lGetDownMP, "VinceDialog.vince_somebodystole", 1);
	AddTo(lGetDownMP, "VinceDialog.vince_youstillhere", 1);
	Clear(lPissing);
	AddTo(lPissing, "AmbientSounds.vinceAhuh", 1);
	Clear(lGotHealth);
	AddTo(lGotHealth, "VinceDialog.vince_positive2", 1);
	Clear(lGotHealthFood);
	AddTo(lGotHealthFood, "VinceDialog.vince_positive1", 1);
	Clear(lGotCrackHealth);
	AddTo(lGotCrackHealth, "AmbientSounds.vinceAhuh", 1);
	Clear(lFollowMe);
	AddTo(lFollowMe, "VinceDialog.vince_ayyy", 1);
	Clear(lStayHere);
	AddTo(lStayHere, "VinceDialog.vince_heyman", 1);
	Clear(lSignPetition);
	AddTo(lSignPetition, "VinceDialog.vince_ayyy", 1);
	AddTo(lSignPetition, "VinceDialog.vince_sure", 1);
	return;
}
