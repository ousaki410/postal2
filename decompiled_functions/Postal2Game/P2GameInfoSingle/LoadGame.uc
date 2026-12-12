Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.LoadGame'
function LoadGame()
{
	local int Slot;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " LoadGame(): Slot="), string(Slot)));
	P2RootWindow(GetPlayer().Player.InteractionMaster.BaseMenu).StartingGame();
	GetPlayer().myHUD.bHideHUD = true;
	// End:0x18B
	if(bShowScreen)
	{
		SaveInfo = MySlotInfoMgr.GetInfo(Slot).Name;
		LoadTex = MySlotInfoMgr.GetInfo(Slot).LoadScreen;
		// End:0xE0
		if(__NFUN_123__(LoadTex, ""))
		{
			ForcedLoadTex = Texture(DynamicLoadObject(LoadTex, Class'Engine.Texture'));			
		}
		else
		{
			i = 0;
			J0xE7:

			// End:0x18B [Loop If]
			if(__NFUN_150__(i, DayNames.Length))
			{
				// End:0x181
				if(__NFUN_130__(__NFUN_153__(__NFUN_125__(SaveInfo), __NFUN_125__(DayNames[i])), __NFUN_132__(__NFUN_124__(__NFUN_128__(SaveInfo, __NFUN_125__(DayNames[i])), DayNames[i]), __NFUN_124__(__NFUN_128__(SaveInfo, __NFUN_146__(__NFUN_125__(DayNames[i]), 1)), __NFUN_112__("*", DayNames[i])))))
				{
					ForcedLoadTex = LoadingScreens[i];
					i = DayNames.Length;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xE7;
			}
		}
	}
	// End:0x1F8
	if(__NFUN_132__(xManager.bClassicLoadScreens, __NFUN_151__(__NFUN_126__(SaveInfo, ClassicSaveText), 0)))
	{
		i = 0;
		J0x1B8:

		// End:0x1F8 [Loop If]
		if(__NFUN_150__(i, LoadingScreens.Length))
		{
			// End:0x1EE
			if(__NFUN_114__(ForcedLoadTex, LoadingScreens[i]))
			{
				ForcedLoadTex = ClassicLoadTex[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1B8;
		}
	}
	SendPlayerTo(GetPlayer(), __NFUN_112__("?load=", string(Slot)), true);
	return;
}
