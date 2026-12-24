// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo'
class PLGameInfo extends PLBaseGameInfo
	config
	hidecategories(Shadow,Movement,Collision,Lighting,LightColor,Karma,Force,Shadow);

state C4BrokenState
	{
	}

defaultproperties
{
		KennelGoalDefault=ErrandGoalTag'(name_conflict)_PLGame.ErrandGoalCheckKennels'
		KennelGoalAfterWiseWang=ErrandGoalTag'(name_conflict)_PLGame.ErrandGoalCheckKennelsAfterWang'
		WiseWangGoalDefault=ErrandGoalTag'(name_conflict)_PLGame.ErrandGoalTalkToWiseWang'
		WiseWangGoalAfterKennel=ErrandGoalTag'(name_conflict)_PLGame.ErrandGoalTalkToWiseWangAfterKennels'
		SuperChampClass=Class'PLPawns.PLSuperChamp'
		Days=/* Array type was not detected. */
		GameNameShort="Paradise Lost"
		GameDescription="An unfortunate sequence of events finds the Postal Dude in a mysterious town after awakening from an eleven-year radiation-induced coma."
		IntroURL="PL-intro"
		StartFirstDayURL="PL-highlands.fuk#PlayerStart"
		StartNextDayURL="PL-highlands"
		FinishedDayURL="PL-StartNextDay"
		JailURL="PL-Saloon.fuk#cell"
		ApocalypseTex="PLHud.Newspapers.Paper_6_Apoc"
		ApocalypseComment="PL-Dialog3.DudeNewspaper.Newspaper06-Apoc"
		MenuTitleTex="PL_Product.PL_title"
		GameStateClass=Class'(name_conflict)_PLGame.PLGameState'
		MainMenuName="PLShell.PLMenuMain"
		StartMenuName="PLShell.PLMenuMain"
		GameMenuName="PLShell.PLMenuGame"
		StatsScreenClassName="PLGame.PLStatsScreen"
		MapScreenClassName="PLGame.PLMapScreen"
		ChameleonClass=Class'GameTypes.ChameleonPlus'
		DefaultPlayerClassName="PLGame.PLPostalDude"
		HUDType="PLGame.PLHud"
		DefaultPlayerName="TheDude"
		GameName="POSTAL 2: Paradise Lost"
		MutatorClass="PLGame.PLGameMod"
		PlayerControllerClassName="PLGame.PLDudePlayer"
	}
