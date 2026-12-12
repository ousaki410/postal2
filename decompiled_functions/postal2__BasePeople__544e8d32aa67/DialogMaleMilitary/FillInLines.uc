Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.DialogMaleMilitary.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lFollowMe);
	AddTo(lFollowMe, "WMaleDialog.wm_mil_gogogo", 1);
	AddTo(lFollowMe, "WMaleDialog.wm_mil_moveout", 1);
	AddTo(lFollowMe, "WMaleDialog.wm_mil_huthuthut", 2);
	Clear(lStayHere);
	AddTo(lStayHere, "WMaleDialog.wm_mil_securethearea", 1);
	Clear(lMil_MoveOut);
	AddTo(lMil_MoveOut, "WMaleDialog.wm_mil_gogogo", 1);
	AddTo(lMil_MoveOut, "WMaleDialog.wm_mil_moveout", 1);
	AddTo(lMil_MoveOut, "WMaleDialog.wm_mil_huthuthut", 2);
	AddTo(lMil_MoveOut, "WMaleDialog.wm_mil_go", 2);
	Clear(lMil_ManDown);
	AddTo(lMil_ManDown, "WMaleDialog.wm_mil_mandown", 1);
	AddTo(lMil_ManDown, "WMaleDialog.wm_mil_theykilled", 1);
	AddTo(lMil_ManDown, "WMaleDialog.wm_mil_thelieutenant", 2);
	Clear(lMil_OverThere);
	AddTo(lMil_OverThere, "WMaleDialog.wm_mil_theyreover", 1);
	AddTo(lMil_OverThere, "WMaleDialog.wm_mil_theretheyare", 1);
	Clear(lMil_PickLeader);
	AddTo(lMil_PickLeader, "WMaleDialog.wm_mil_someonesgotta", 1);
	Clear(lMil_NewLeader);
	AddTo(lMil_NewLeader, "WMaleDialog.wm_mil_alrightilldoit", 1);
	AddTo(lMil_NewLeader, "WMaleDialog.wm_mil_okaythatwould", 1);
	Clear(lMil_Commands);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_takethepoint", 1);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_coverourasses", 1);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_watchoutflank", 1);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_combtheperi", 2);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_takeemdown", 2);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_iwantthissit", 2);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_fireatwill", 3);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_retreat", 3);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_coverme", 3);
	AddTo(lMil_Commands, "WMaleDialog.wm_mil_securethearea", 3);
	Clear(lMil_AcceptCommand);
	AddTo(lMil_AcceptCommand, "WMaleDialog.wm_mil_Imonit", 1);
	AddTo(lMil_AcceptCommand, "WMaleDialog.wm_mil_goodtogo", 1);
	AddTo(lMil_AcceptCommand, "WMaleDialog.wm_mil_done", 1);
	Clear(lMil_FindCoward);
	AddTo(lMil_FindCoward, "WMaleDialog.wm_mil_wevegothim", 1);
	AddTo(lMil_FindCoward, "WMaleDialog.wm_mil_likearat", 1);
	AddTo(lMil_FindCoward, "WMaleDialog.wm_mil_hesgoingnowhere", 2);
	AddTo(lMil_FindCoward, "WMaleDialog.wm_mil_nowhereleftto", 2);
	Clear(lMil_RoomSecure);
	AddTo(lMil_RoomSecure, "WMaleDialog.wm_mil_secure", 1);
	AddTo(lMil_RoomSecure, "WMaleDialog.wm_mil_roomsclear", 1);
	AddTo(lMil_RoomSecure, "WMaleDialog.wm_mil_allclear", 2);
	Clear(lMil_BystanderHelp);
	AddTo(lMil_BystanderHelp, "WMaleDialog.wm_mil_heyhelpusout", 1);
	return;
}
