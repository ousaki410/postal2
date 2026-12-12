Couldn't acquire array type for property tag 'HolidayDisplayName' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.HolidayDisplayName: Expected: 93, Actual: 1
Couldn't acquire array type for property tag 'HolidayDescription' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.HolidayDescription: Expected: 216, Actual: 1
Couldn't acquire array type for property tag 'Holidays' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.Holidays: Expected: 639, Actual: 1
Couldn't acquire array type for property tag 'DayNames' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.DayNames: Expected: 65, Actual: 1
Couldn't acquire array type for property tag 'LoadingScreens' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.LoadingScreens: Expected: 15, Actual: 1
Couldn't acquire array type for property tag 'ClassicLoadTex' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.ClassicLoadTex: Expected: 15, Actual: 1
Couldn't acquire array type for property tag 'ClassicModeReplace' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.ClassicModeReplace: Expected: 933, Actual: 1
Couldn't acquire array type for property tag 'NonClassicPickupList' in Class'Postal2Game.P2GameInfoSingle'.
PropertyTag value size error for 'Postal2Game.P2GameInfoSingle.NonClassicPickupList: Expected: 624, Actual: 1
class P2GameInfoSingle extends P2GameInfo
	config
	hidecategories(Shadow,Movement,Collision,Lighting,LightColor,Karma,Force,Shadow);

function ();

defaultproperties
{
	ApocalypseTex="p2misc_full.newspaper_day_5a"
	ApocalypseComment="DudeDialog.dude_news_Apocalypse"
	HolidayDisplayName=/* Array type was not detected. */
	HolidayDescription=/* Array type was not detected. */
	Holidays=/* Array type was not detected. */
	ArrestedScreenTex="P2Misc.Backgrounds.menu_busted"
	MenuTitleTex="P2Misc.Logos.postal2underlined"
	GameStateClass=Class'Postal2Game.GameState'
	MainMenuName="Shell.MenuMain"
	StartMenuName="Shell.MenuMain"
	GameMenuName="Shell.MenuGame"
	StatsScreenClassName="Postal2Game.StatsScreen"
	MapScreenClassName="Postal2Game.MapScreen"
	EasySaveMessageString="Easy Saving"
	AutoSaveMessageString="Auto Saving (can be disabled in Options menu)"
	CheckpointSaveMessageString="Checkpoint reached, saving..."
	ForcedSaveMessageString="Saving start of new day"
	NormalSaveMessageString="Saving"
	RunningStateName="Running"
	DifficultyNames[0]="Liebermode"
	DifficultyNames[1]="Too Easy"
	DifficultyNames[2]="Very Easy"
	DifficultyNames[3]="Easy"
	DifficultyNames[4]="Remedial"
	DifficultyNames[5]="Average"
	DifficultyNames[6]="Aggressive"
	DifficultyNames[7]="Hard"
	DifficultyNames[8]="Very Hard"
	DifficultyNames[9]="Manic"
	DifficultyNames[10]="Hestonworld"
	DifficultyNames[11]="Insane-o"
	DifficultyNames[12]="They Hate Me"
	DifficultyNames[13]="POSTAL"
	DifficultyNames[14]="Impossible"
	DifficultyNames[15]="Ludicrous"
	CustomDifficultyName="Custom"
	FinStop=41
	MultCast=10
	DayNames=/* Array type was not detected. */
	LoadingScreens=/* Array type was not detected. */
	ForceDayOnStartup=-1
	ClassicLoadTex=/* Array type was not detected. */
	ClassicModeReplace=/* Array type was not detected. */
	NonClassicPickupList=/* Array type was not detected. */
	ClassicSaveText="(Classic)"
	bAllowClassicGame=true
	bIsValid=false
	bDelayedStart=false
	bWaitingToStartMatch=true
	bAllowBehindView=true
	DefaultPlayerClassName="GameTypes.AWPostalDude"
	MutatorClass="Postal2Game.P2GameMod"
}
