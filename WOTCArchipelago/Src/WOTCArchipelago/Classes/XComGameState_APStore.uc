class XComGameState_APStore extends XComGameState_BaseObject;

enum EAPStoreArray
{
	eAPStoreArray_ChecksDone,
	eAPStoreArray_CheckBuffer,
};

var private array<name> ChecksDone;
var private array<name> CheckBuffer;

static function array<name> ReadArray(EAPStoreArray APStoreArray, optional XComGameState NewGameState)
{
	local XComGameState_APStore		APStore;
	local array<name>				EmptyArray;

	`AMLOG("Reading " $ GetEnum(Enum'EAPStoreArray', APStoreArray));

	if (NewGameState != none)
	{
		foreach NewGameState.IterateByClassType(class'XComGameState_APStore', APStore) break;
	}

	if (APStore == none)
	{
		APStore = XComGameState_APStore(`XCOMHISTORY.GetSingleGameStateObjectForClass(class'XComGameState_APStore', true));
	}

	if (APStore == none)
	{
		`AMLOG("No APStore found");
		EmptyArray.Length = 0;
		return EmptyArray;
	}

	switch (APStoreArray)
	{
		case eAPStoreArray_ChecksDone:
			return APStore.ChecksDone;
		case eAPStoreArray_CheckBuffer:
			return APStore.CheckBuffer;
	}
}

static function WriteArray(EAPStoreArray APStoreArray, array<name> NewArray, XComGameState NewGameState)
{
	local XComGameState_APStore APStore;

	`AMLOG("Writing " $ GetEnum(Enum'EAPStoreArray', APStoreArray) $ " of length " $ NewArray.Length);

	foreach NewGameState.IterateByClassType(class'XComGameState_APStore', APStore) break;
	if (APStore == none)
	{
		APStore = XComGameState_APStore(`XCOMHISTORY.GetSingleGameStateObjectForClass(class'XComGameState_APStore', true));
		if (APStore == none)
		{
			APStore = XComGameState_APStore(NewGameState.CreateNewStateObject(class'XComGameState_APStore'));
		}
		else
		{
			APStore = XComGameState_APStore(NewGameState.ModifyStateObject(class'XComGameState_APStore', APStore.ObjectID));
		}
	}

	switch (APStoreArray)
	{
		case eAPStoreArray_ChecksDone:
			APStore.ChecksDone = NewArray;
			break;
		case eAPStoreArray_CheckBuffer:
			APStore.CheckBuffer = NewArray;
			break;
	}
}
