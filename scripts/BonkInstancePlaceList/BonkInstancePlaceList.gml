// Feather disable all

/// Returns a ds_list containing Bonk instances that *probably* touch the provided Bonk instance.
/// Normal operation would be to not provide a list in which case this function will return a
/// statically allocated list that contains all probable colliding instances. However, you may
/// choose to specify a list. Any (probable) collisions are appended to the end of the list you
/// provide.
/// 
/// Collision checks happen in the XY plane. You specify a `dX` and `dY` value to collision the
/// subject Bonk instance in a different position to where its `x` and `y` position would otherwise
/// indicate.
/// 
/// You may also filter what shapes you do and don't want to test for by setting the optional
/// `groupFilter` parameter. Please see `BonkFilter()` for more information.
/// 
/// @param subjectInstance
/// @param dX
/// @param dY
/// @param [objectOrArray=BonkObject]
/// @param [groupFilter]
/// @param [list]

function BonkInstancePlaceList(_subjectInstance, _dX, _dY, _objectOrArray = BonkObject, _groupFilter = undefined, _list = undefined)
{
    static _staticList = ds_list_create();
    
    if (not __BonkIsInstance(_subjectInstance))
    {
        __BonkError("Can only use `BonkInstancePlaceList()` with instances");
    }
    
    if (_list == undefined)
    {
        _list = _staticList;
        ds_list_clear(_list);
        var _listStart = 0;
    }
    else
    {
        var _listStart = ds_list_size(_list);
    }
    
    with(_subjectInstance)
    {
        if (is_array(_objectOrArray))
        {
            var _i = 0;
            repeat(array_length(_objectOrArray))
            {
                instance_place_list(x + _dX, y + _dY, _objectOrArray[_i], _list, false);
                ++_i;
            }
        }
        else
        {
            instance_place_list(x + _dX, y + _dY, _objectOrArray, _list, false);
        }
    }
    
    if ((_groupFilter != undefined) && (_groupFilter != 0))
    {
        var _i = ds_list_size(_list)-1;
        repeat(_i+1 - _listStart)
        {
            if (not BonkFilterTest(_list[| _i].bonkGroup, _groupFilter))
            {
                ds_list_delete(_list, _i);
            }
            
            --_i;
        }
    }
    
    return _list;
}