Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMainMenu.CreateMenuContents'
function CreateMenuContents()
{
	super(BaseMenuBig).CreateMenuContents();
	AddTitleBitmap(TitleTexture);
	NewChoice = AddChoice(NewGameText, "", ItemFont, ItemAlign);
	LoadChoice = AddChoice(LoadGameText, OptionUnavailableInDemoHelpText, ItemFont, ItemAlign);
	LoadChoice.bActive = __NFUN_129__(GetLevel().IsDemoBuild());
	OptionsChoice = AddChoice(OptionsText, "", ItemFont, ItemAlign);
	ExitChoice = AddChoice(ExitGameText, "", ItemFont, ItemAlign);
	ShellRootWindow(Root).bFixSave = false;
	return;
}
