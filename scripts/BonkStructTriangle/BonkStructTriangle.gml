// Feather disable all

/// Constructor that creates a Bonk triangle as a struct rather than an instance. For further
/// information please refer to `BonkSetupTriangle()` (though native GameMaker variables other
/// than `x` and `y` will not be set for structs).
/// 
/// @param x1
/// @param y1
/// @param z1
/// @param x2
/// @param y2
/// @param z2
/// @param x3
/// @param y3
/// @param z3
/// @param [groupVector=BONK_DEFAULT_GROUP]

//Set up statics
with(static_get(BonkStructTriangle))
{
    __BonkCommonTriangle();
}

function BonkStructTriangle(_x1, _y1, _z1, _x2, _y2, _z2, _x3, _y3, _z3, _groupVector = BONK_DEFAULT_GROUP) : __BonkClassShared(_groupVector) constructor
{
    x1 = _x1;
    y1 = _y1;
    z1 = _z1;
    
    x2 = _x2;
    y2 = _y2;
    z2 = _z2;
    
    x3 = _x3;
    y3 = _y3;
    z3 = _z3;
    
    hardEdge12 = BONK_EXPERIMENT_FORCE_EDGE_KIND ?? true;
    hardEdge23 = BONK_EXPERIMENT_FORCE_EDGE_KIND ?? true;
    hardEdge31 = BONK_EXPERIMENT_FORCE_EDGE_KIND ?? true;
    
    __matrix = undefined;
    
    static __SetPositionFree = function() {}
    static __SetPositionInWorld = function() {}
    
    SetPosition = __SetPositionFree;
    
    static __AddWorldOffset = function(_dX, _dY, _dZ)
    {
        x1 += _dX;
        y1 += _dY;
        z1 += _dZ;
        
        x2 += _dX;
        y2 += _dY;
        z2 += _dZ;
        
        x3 += _dX;
        y3 += _dY;
        z3 += _dZ;
    }
    
    static DebugDraw = function(_color = undefined, _wireframe = undefined, _softEdgeColor = undefined)
    {
        __BONK_VERIFY_UGG
        if (_wireframe)
        {
            if ((_color != undefined) && (_softEdgeColor == undefined))
            {
                _softEdgeColor = merge_colour(_color, c_white, 0.66);
            }
            
            if (_color == _softEdgeColor)
            {
                UggTriangle(x1, y1, z1,   x2, y2, z2,   x3, y3, z3,   _color, true);
            }
            else
            {
                UggLine(x1, y1, z1,   x2, y2, z2,   hardEdge12? _color : _softEdgeColor, undefined, true);
                UggLine(x2, y2, z2,   x3, y3, z3,   hardEdge23? _color : _softEdgeColor, undefined, true);
                UggLine(x3, y3, z3,   x1, y1, z1,   hardEdge31? _color : _softEdgeColor, undefined, true);
            }
        }
        else
        {
            UggTriangle(x1, y1, z1,   x2, y2, z2,   x3, y3, z3,   _color, false);
        }
    }
    
    static GetAABB = function()
    {
        return {
            xMin: min(x1, x2, x3),
            yMin: min(y1, y2, y3),
            zMin: min(z1, z2, z3),
            xMax: max(x1, x2, x3),
            yMax: max(y1, y2, y3),
            zMax: max(z1, z2, z3),
        };
    }
}