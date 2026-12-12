Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.ShowKeyStr'
function ShowKeyStr()
{
	local @NULL bind;

	// End:0xF2
	if(__NFUN_130__(__NFUN_153__(iInput, 0), __NFUN_150__(iInput, bind.astrKeys.Length)))
	{
		strkey = bind.astrKeys[iInput];
		// End:0x9A
		if(__NFUN_114__(FPSHUD(GetPlayerOwner().myHUD).MyButtons.GetIcon(bind.aiKeys[iInput]), blank))
		{
			bind.win.SetValue(iInput, strkey);			
		}
		else
		{
			bind.win.SetValue(iInput, strkey, FPSHUD(GetPlayerOwner().myHUD).MyButtons.GetIcon(bind.aiKeys[iInput]));
		}		
	}
	else
	{
		bind.win.SetValue(iInput, strkey, blank);
	}
	return;
}
