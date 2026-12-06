// Feather disable all

/// Sets whether Ugg's native volume shader should use lighting. Lighting parameters can be set
/// by adjusting the `UGG_LIGHT_*` configuration macros.
/// 
/// @param state

function UggSetLitVolumes(_state)
{
    __UGG_GLOBAL
    _global.__litVolumes = _state;
}