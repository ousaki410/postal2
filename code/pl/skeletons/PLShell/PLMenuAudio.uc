// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u
// Performing command: 'obj decompile PLShell.PLMenuAudio'
class PLMenuAudio extends ShellMenuCW
	config;

function ();

defaultproperties
{
	AudioTitleText="Audio"
	MusicText="Music Volume"
	MusicHelp="Controls music volume"
	EffectsText="Sound Volume"
	EffectsHelp="Controls sound volume"
	AudioModeText="Audio Mode"
	AudioModeHelp="Determines what audio mode sounds will play in"
	AudioModes[0]="Software 3D"
	AudioModes[1]="Hardware 3D"
	AudioModes[2]="Hardware 3D+EAX"
	AudioModes[3]="Safe Mode"
	AudioMemText="Dialog Variety"
	AudioMemHelp="Allows for more dialog but uses more memory"
	FilterExplicitText="Reduce Explicit Language"
	FilterExplicitHelp="Reduces the amount of explicit language"
	BleepExplicitText="Bleep Explicit Words"
	BleepExplicitHelp="Bleeps out all explicit words"
	ReverseStereoText="Reverse Stereo"
	ReverseStereoHelp="Reverses the left and right audio channels."
	MessageBeepText="Message Beep"
	MessageBeepHelp="Turn on to beep when certain messages are displayed"
	AnnouncerText="Announcer"
	AnnouncerHelp="Determines how much the announcer will talk during multiplayer games"
	AnnouncerSettingsText=/* Array type was not detected. */
	AnnouncerVoiceText="Announcer Voice"
	AnnouncerVoiceHelp="Chooses the announcer voice"
	NoMemUseageTitle="Limited Dialog Variety"
	NoMemUseageText="To reduce demo memory size, there is one dialog variety setting for the demo. The full version of the game has several settings for added variety of the character dialog."
	EnableSubtitlesText="Enable Subtitles"
	EnableSubtitlesHelp="Press to enable subtitles"
	SubtitlesLanguageText="Subtitles Language"
	SubtitlesLanguageHelp="Chooses subtitles language"
	SubtitlesLanguages[0]="English"
	SubtitlesLanguages[1]="简体中文"
	SubtitlesLanguages[2]="Português"
	SubtitlesSizeText="Subtitles Size"
	SubtitlesSizeHelp="Chooses subtitles size on screen"
	SubtitlesSizes[0]="Normal"
	SubtitlesSizes[1]="Little"
	MenuWidth=550.0000000
	fCommonCtlArea=0.4000000
}
