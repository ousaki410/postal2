Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.GetDialogObj'
function GetDialogObj()
{
	local string strClass;

	replaceStr = strClass;
	// End:0x27F
	if(bLocalizedDialog)
	{
		// End:0xAB
		if(__NFUN_132__(__NFUN_132__(__NFUN_122__(strClass, "BasePeople.DialogFemaleAlt"), __NFUN_122__(strClass, "BasePeople.DialogFemaleBlack")), __NFUN_122__(strClass, "BasePeople.DialogFemaleMex")))
		{
			replaceStr = "BasePeople.DialogFemale";
		}
		// End:0x180
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_122__(strClass, "BasePeople.DialogMaleAlt"), __NFUN_122__(strClass, "BasePeople.DialogMaleBlack")), __NFUN_122__(strClass, "BasePeople.DialogMaleMex")), __NFUN_122__(strClass, "BasePeople.DialogMikeJ")), __NFUN_122__(strClass, "BasePeople.DialogGay")))
		{
			replaceStr = "BasePeople.DialogMale";
		}
		// End:0x1EF
		if(__NFUN_132__(__NFUN_122__(strClass, "BasePeople.DialogFanatic"), __NFUN_122__(strClass, "BasePeople.DialogHabib")))
		{
			replaceStr = "BasePeople.DialogHabibLocalized";
		}
		// End:0x236
		if(__NFUN_122__(strClass, "BasePeople.DialogDude"))
		{
			replaceStr = "BasePeople.DialogDudeLocalized";
		}
		// End:0x27F
		if(__NFUN_122__(strClass, "BasePeople.DialogVince"))
		{
			replaceStr = "BasePeople.DialogVinceLocalized";
		}
	}
	return super.GetDialogObj(replaceStr);
	return;
}
