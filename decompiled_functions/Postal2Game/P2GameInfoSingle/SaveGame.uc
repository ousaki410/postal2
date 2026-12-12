Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SaveGame'
function SaveGame()
{
	local int Slot;

	// End:0x22
	if(TheGameState.bNoEDWeapons)
	{
		ClassicFlag = __NFUN_112__(" ", ClassicSaveText);
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " SaveGame(): Slot="), string(Slot)), " bAutoSave="), string(bDoAutoSave)), " bForcedAutoSave="), string(bForcedAutoSave)), " the game state difficulty "), string(TheGameState.GameDifficulty)));
	GetPlayer().ConsoleCommand("ResetSmoothingOnSave");
	TheGameState.bNoHolidays = bNoHolidays;
	// End:0x1A5
	if(bShowMessage)
	{
		// End:0x119
		if(__NFUN_154__(Slot, 20))
		{
			GetPlayer().ClientMessage(EasySaveMessageString);			
		}
		else
		{
			// End:0x148
			if(__NFUN_130__(__NFUN_154__(Slot, 21), bForcedAutoSave))
			{
				GetPlayer().ClientMessage(ForcedSaveMessageString);				
			}
			else
			{
				// End:0x16C
				if(__NFUN_154__(Slot, 21))
				{
					GetPlayer().ClientMessage(AutoSaveMessageString);					
				}
				else
				{
					// End:0x190
					if(__NFUN_154__(Slot, 19))
					{
						GetPlayer().ClientMessage(CheckpointSaveMessageString);						
					}
					else
					{
						GetPlayer().ClientMessage(NormalSaveMessageString);
					}
				}
			}
		}
	}
	WasMostRecentGameSlot = MostRecentGameSlot;
	bWasNightmareSave = bNightmareSave;
	MostRecentGameSlot = Slot;
	// End:0x1F5
	if(__NFUN_130__(__NFUN_130__(InNightmareMode(), __NFUN_155__(Slot, 19)), __NFUN_155__(Slot, 21)))
	{
		bNightmareSave = true;
	}
	SaveResult = bool(ConsoleCommand(__NFUN_112__("SaveGame ", string(Slot))));
	// End:0x38C
	if(SaveResult)
	{
		__NFUN_231__("Save Successful!");
		// End:0x270
		if(TheGameState.DidPlayerCheat())
		{
			// End:0x267
			if(GetPlayer().DebugEnabled())
			{
				IsCheated = "**";				
			}
			else
			{
				IsCheated = "*";
			}
		}
		MySlotInfoMgr.SetInfo(Slot, __NFUN_112__(__NFUN_168__(__NFUN_168__(__NFUN_112__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_112__(IsCheated, GetDayName()), "-"), Level.Title), "-"), GetDiffName(TheGameState.GameDifficulty)), EnhancedFlag), "-"), GameNameShort), ClassicFlag), GetCurrentDay(), __NFUN_112__(__NFUN_112__(__NFUN_168__(__NFUN_168__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(Level.Year), "-"), Val2Str(Level.Month, 2)), "-"), Val2Str(Level.Day, 2)), ":"), Val2Str(Level.Hour, 2)), ":"), Val2Str(Level.Minute, 2)), int(ConsoleCommand("GETGMTIME")), string(GetCurrentDayBase().LoadTex));		
	}
	else
	{
		__NFUN_231__("Save failed. Please try again...");
		GetPlayer().ClientMessage("Save failed. Please try again...");
		MostRecentGameSlot = WasMostRecentGameSlot;
		bNightmareSave = bWasNightmareSave;
	}
	return SaveResult;
	return;
}
