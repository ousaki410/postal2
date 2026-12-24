// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u
// Performing command: 'obj decompile PLShell.PLDebugMenu'
class PLDebugMenu extends ShellMenuCW
	config;

function ();

defaultproperties
{
	TitleText="Debug Menu"
	ResetCopsText="Reset Wanted Meter"
	ResetCopsHelp="Zeroes wanted meter"
	WarpText="Warp to Map..."
	WarpHelp="Warps to a map of your choice."
	MondayText="Set Day to Monday"
	TuesdayText="Set Day to Tuesday"
	WednesdayText="Set Day to Wednesday"
	ThursdayText="Set Day to Thursday"
	FridayText="Set Day to Friday"
	ApocalypseText="Set Day to Apocalypse"
	ShowdownText="Set Day to Showdown"
	DisableDebugText="DISABLE DEBUG MENU"
	MondayHelp="Sets current day to Monday but does not change map."
	TuesdayHelp="Sets current day to Tuesday but does not change map."
	WednesdayHelp="Sets current day to Wednesday but does not change map."
	ThursdayHelp="Sets current day to Thursday but does not change map."
	FridayHelp="Sets current day to Friday but does not change map."
	ApocalypseHelp="Sets current day to the Apocalypse but does not change map."
	ShowdownHelp="Sets current day to the Showdown but does not change map."
	DisableDebugHelp="Turns off the debug menu."
	MondayText2="Start Monday"
	TuesdayText2="Start Tuesday"
	WednesdayText2="Start Wednesday"
	ThursdayText2="Start Thursday"
	FridayText2="Start Friday"
	ApocalypseText2="Start Apocalypse"
	ShowdownText2="Start Showdown"
	MondayHelp2="Starts Monday from the beginning of the day, including intro movie."
	TuesdayHelp2="Starts Tuesday from the beginning of the day, including intro movie."
	WednesdayHelp2="Starts Wednesday from the beginning of the day, including intro movie."
	ThursdayHelp2="Starts Thursday from the beginning of the day, including intro movie."
	FridayHelp2="Starts Friday from the beginning of the day, including intro movie."
	ApocalypseHelp2="Starts the Apocalypse the beginning, including intro movie."
	ShowdownHelp2="Starts the Showdown from the beginning, including intro movie."
	CompleteTodaysErrandsText="Finish Today's Errands"
	CompleteTodaysErrandsHelp="Marks all of today's errands complete. The next map transition will bring you to the end-of-day movie."
	RestartText="Restart Current Map"
	RestartHelp="Reloads current map."
	LoadoutText="Get some gear"
	LoadoutHelp="Gives you some weapons and powerups about equivalent to what you'd normally find for the day you're playing."
	CustomMapWidth=350
	CustomMapHeight=250
	MenuWidth=500.0000000
	ItemHeight=20.0000000
}
