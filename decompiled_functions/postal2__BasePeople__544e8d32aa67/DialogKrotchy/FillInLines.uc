Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.DialogKrotchy.FillInLines'
function FillInLines()
{
	Clear(lDoHeroics);
	Clear(lCloseToWeapon);
	Clear(lKrotchy_HaveANiceDay);
	AddTo(lKrotchy_HaveANiceDay, "KrotchyDialog.wm_krotchy_haveakrotchy", 1);
	Clear(lKrotchy_HeyKids);
	AddTo(lKrotchy_HeyKids, "KrotchyDialog.wm_krotchy_heykidsim", 1);
	Clear(lKrotchy_SoldOut1);
	AddTo(lKrotchy_SoldOut1, "KrotchyDialog.wm_krotchy_webeallsoldout", 1);
	Clear(lKrotchy_SoldOut2);
	AddTo(lKrotchy_SoldOut2, "KrotchyDialog.wm_krotchy_theresstill", 1);
	Clear(lKrotchy_TakesBribe);
	AddTo(lKrotchy_TakesBribe, "KrotchyDialog.wm_krotchy_bitchyougot", 1);
	Clear(lDecideToFight);
	AddTo(lDecideToFight, "KrotchyDialog.wm_krotchy_gotcajones", 1);
	AddTo(lDecideToFight, "KrotchyDialog.wm_krotchy_youthinkyou", 1);
	Clear(lWhileFighting);
	AddTo(lWhileFighting, "KrotchyDialog.wm_krotchy_gotcajones", 1);
	AddTo(lWhileFighting, "KrotchyDialog.wm_krotchy_youthinkyou", 1);
	Clear(lGetBumped);
	AddTo(lGetBumped, "KrotchyDialog.wm_krotchy_getoffme", 1);
	Clear(lLaughing);
	AddTo(lLaughing, "WMaleDialog.wm_laugh", 1);
	Clear(lSnickering);
	AddTo(lSnickering, "WMaleDialog.wm_snicker", 1);
	Clear(lGetMad);
	AddTo(lGetMad, "KrotchyDialog.wm_krotchy_getoffme", 1);
	AddTo(lGetMad, "WMaleDialog.wm_ow", 1);
	return;
}
