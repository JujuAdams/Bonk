// Feather disable all

// TODO - Remove this abstracted function

function __BonkCapsuleCollideTriangle(_capsuleX, _capsuleY, _capsuleZ, _capsuleHeight, _capsuleRadius,   _triangleShape,   _triX1, _triY1, _triZ1,   _triX2, _triY2, _triZ2,   _triX3, _triY3, _triZ3,   _hardEdge12, _hardEdge23, _hardEdge31,   _struct = undefined)
{
    if (BONK_EXPERIMENT_FORCE_EDGE_KIND != undefined)
    {
        _hardEdge12 = BONK_EXPERIMENT_FORCE_EDGE_KIND;
        _hardEdge23 = BONK_EXPERIMENT_FORCE_EDGE_KIND;
        _hardEdge31 = BONK_EXPERIMENT_FORCE_EDGE_KIND;
    }
    
    static _staticStruct = new BonkResultCollide();
    var _reaction = _struct ?? _staticStruct;
    
    var _dX12 = _triX2 - _triX1;
    var _dY12 = _triY2 - _triY1;
    var _dZ12 = _triZ2 - _triZ1;
    
    var _dX23 = _triX3 - _triX2;
    var _dY23 = _triY3 - _triY2;
    var _dZ23 = _triZ3 - _triZ2;
    
    var _dX31 = _triX1 - _triX3;
    var _dY31 = _triY1 - _triY3;
    var _dZ31 = _triZ1 - _triZ3;
    
    var _edgeSqrLength12 = _dX12*_dX12 + _dY12*_dY12 + _dZ12*_dZ12;
    var _edgeSqrLength23 = _dX23*_dX23 + _dY23*_dY23 + _dZ23*_dZ23;
    var _edgeSqrLength31 = _dX31*_dX31 + _dY31*_dY31 + _dZ31*_dZ31;
    
    var _normalX = _dZ12*_dY31 - _dY12*_dZ31;
    var _normalY = _dX12*_dZ31 - _dZ12*_dX31;
    var _normalZ = _dY12*_dX31 - _dX12*_dY31;
    
    var _length = sqrt(_normalX*_normalX + _normalY*_normalY + _normalZ*_normalZ);
    if (_length > 0)
    {
        var _coeff = 1 / _length;
        _normalX *= _coeff;
        _normalY *= _coeff;
        _normalZ *= _coeff;
    }
    
    if (_normalZ == 0)
    {
        if ((_normalX == 0) && (_normalY == 0))
        {
            //Gegenerate triangle
            return _reaction.Null();
        }
        else
        {
            var _penDepth = clamp(_triZ1 - _capsuleZ, 0, _capsuleHeight);
        }
    }
    else
    {
        var _penDepth = undefined;
        
        //Calculate the intersection point between the axis of the capsule and the triangle's plane
        var _trace = dot_product_3d(_triX1 - _capsuleX, _triY1 - _capsuleY, _triZ1 - _capsuleZ, _normalX, _normalY, _normalZ) / _normalZ;
        var _traceX = _capsuleX;
        var _traceY = _capsuleY;
        var _traceZ = _capsuleZ + _trace;
        
        //Check the intersection point is on the inner side of the edge 1->2
        //If we fail, these values fall through
        var _tempX = _traceX - _triX1;
        var _tempY = _traceY - _triY1;
        var _tempZ = _traceZ - _triZ1;
        
        var _edgeSqrLen = _edgeSqrLength12;
        var _edgeX = _dX12;
        var _edgeY = _dY12;
        var _edgeZ = _dZ12;
        
        if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                           _tempX*_edgeZ - _tempZ*_edgeX,
                           _tempY*_edgeX - _tempX*_edgeY,
                           _normalX, _normalY, _normalZ) > 0)
        {
            
            //Check the intersection point is on the inner side of the edge 2->3
            //If we fail, these values fall through
            _tempX = _traceX - _triX2;
            _tempY = _traceY - _triY2;
            _tempZ = _traceZ - _triZ2;
            
            _edgeSqrLen = _edgeSqrLength23;
            _edgeX = _dX23;
            _edgeY = _dY23;
            _edgeZ = _dZ23;
            
            if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                               _tempX*_edgeZ - _tempZ*_edgeX,
                               _tempY*_edgeX - _tempX*_edgeY,
                               _normalX, _normalY, _normalZ) > 0)
            {
                
                //Check the intersection point is on the inner side of the edge 3->1
                //If we fail, these values fall through
                _tempX = _traceX - _triX3;
                _tempY = _traceY - _triY3;
                _tempZ = _traceZ - _triZ3;
                
                _edgeSqrLen = _edgeSqrLength31;
                _edgeX = _dX31;
                _edgeY = _dY31;
                _edgeZ = _dZ31;
                
                if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                                   _tempX*_edgeZ - _tempZ*_edgeX,
                                   _tempY*_edgeX - _tempX*_edgeY,
                                   _normalX, _normalY, _normalZ) > 0)
                {
                    //Intersection point is within the triangle
                    _penDepth = clamp(_trace, 0, _capsuleHeight);
                }
            }
        }
        
        if (_penDepth == undefined)
        {
            //Catch intersection points that are outside the triangle
            
            //Work backwards to get the original vertex z component
            var _triZ = _tempZ - _trace;
            
            //The projection of the edge vector onto the capsule axis will always just be the z-component because
            //the axis vector is {0,0,1}
            if (_edgeZ*_edgeZ == _edgeSqrLen)
            {
                _penDepth = clamp(_triZ, 0, _capsuleHeight);
            }
            else
            {
                var _gradient = clamp((_tempX*_edgeX + _tempY*_edgeY) / (_edgeSqrLen - _edgeZ*_edgeZ), 0, 1);
                _penDepth = clamp(_gradient*_edgeZ - _triZ, 0, _capsuleHeight);
            }
        }
    }
    
    var _refX = _capsuleX;
    var _refY = _capsuleY;
    var _refZ = _capsuleZ + _penDepth;
    
    //Check the reference point is on the inner side of the edge 1->2
    //If we fail, these values fall through
    var _tempX = _refX - _triX1;
    var _tempY = _refY - _triY1;
    var _tempZ = _refZ - _triZ1;
    
    //Sneaky distance-to-plane check as an early-out
    var _refToPlaneDist = dot_product_3d(_tempX, _tempY, _tempZ, _normalX, _normalY, _normalZ);
    if (abs(_refToPlaneDist) > _capsuleRadius)
    {
        return _reaction.Null();
    }
    
    var _hardEdgePrev = _hardEdge31;
    var _hardEdge     = _hardEdge12;
    var _hardEdgeNext = _hardEdge23;
    
    var _inside = false;
    
    _edgeSqrLen = _edgeSqrLength12;
    _edgeX = _dX12;
    _edgeY = _dY12;
    _edgeZ = _dZ12;
    
    if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                       _tempX*_edgeZ - _tempZ*_edgeX,
                       _tempY*_edgeX - _tempX*_edgeY,
                       _normalX, _normalY, _normalZ) > 0)
    {
        //Check the reference point is on the inner side of the edge 2->3
        //If we fail, these values fall through
        _tempX = _refX - _triX2;
        _tempY = _refY - _triY2;
        _tempZ = _refZ - _triZ2;
        
        _hardEdgePrev = _hardEdge;
        _hardEdge     = _hardEdgeNext;
        _hardEdgeNext = _hardEdge31;
        
        _edgeSqrLen = _edgeSqrLength23;
        _edgeX = _dX23;
        _edgeY = _dY23;
        _edgeZ = _dZ23;
        
        if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                           _tempX*_edgeZ - _tempZ*_edgeX,
                           _tempY*_edgeX - _tempX*_edgeY,
                           _normalX, _normalY, _normalZ) > 0)
        {
            //Check the reference point is on the inner side of the edge 3->1
            //If we fail, these values fall through
            _tempX = _refX - _triX3;
            _tempY = _refY - _triY3;
            _tempZ = _refZ - _triZ3;
            
            _hardEdgePrev = _hardEdge;
            _hardEdge     = _hardEdgeNext;
            _hardEdgeNext = _hardEdge12;
            
            _edgeSqrLen = _edgeSqrLength31;
            _edgeX = _dX31;
            _edgeY = _dY31;
            _edgeZ = _dZ31;
            
            if (dot_product_3d(_tempZ*_edgeY - _tempY*_edgeZ,
                               _tempX*_edgeZ - _tempZ*_edgeX,
                               _tempY*_edgeX - _tempX*_edgeY,
                               _normalX, _normalY, _normalZ) > 0)
            {
                //Reference point is inside the triangle
                _hardEdge = false;
                _inside = true;
            }
        }
    }
    
    if (not _inside)
    {
        //Catch reference point that is outside the triangle and is a hard edge
        
        //Calculate the direction to push the reference point away from the triangle. This is the perpendicular
        //vector from the edge to the reference point
        var _dot = dot_product_3d(_edgeX, _edgeY, _edgeZ, _tempX, _tempY, _tempZ) / _edgeSqrLen;
        if (_dot <= 0)
        {
            _hardEdge |= _hardEdgePrev;
        }
        else if (_dot >= 1)
        {
            _hardEdge |= _hardEdgeNext;
        }
        
        _dot = clamp(_dot, 0, 1);
        
        var _pushX = _tempX - _dot*_edgeX; 
        var _pushY = _tempY - _dot*_edgeY;
        var _pushZ = _tempZ - _dot*_edgeZ;
        
        var _pushLength = point_distance_3d(0, 0, 0, _pushX, _pushY, _pushZ);
        if (_pushLength >= _capsuleRadius)
        {
            return _reaction.Null();
        }
    }
    
    if (not _hardEdge)
    {
        //Soft edge
        
        if (_refToPlaneDist == 0)
        {
            //If the reference point is on the plane then ...
            
            if (_normalZ > 0)
            {
                //Push the capsule up if the triangle is up-facing
                var _pushLength = _capsuleRadius + (_penDepth / _normalZ);
            }
            else if (_normalZ < 0)
            {
                //Push the capsule down if the triangle is down-facing
                var _pushLength = _capsuleRadius + ((_capsuleHeight - _penDepth) / _normalZ);
            }
            else
            {
                //Push the capsule sideways out if the triangle plane is perfectly vertical
                var _pushLength = _capsuleRadius;
            }
        }
        else
        {
            //The reference point is inside the triangle but not exactly on the plane
            //This happens when the very end of a cap intersects the plane
            var _pushLength = __BONK_TRIANGLE_BIDIRECTIONAL? (sign(_refToPlaneDist) * (_capsuleRadius - abs(_refToPlaneDist))) : (_capsuleRadius - _refToPlaneDist);
        }
          
        with(_reaction)
        {
            shape = _triangleShape;
                    
            dX = _pushLength*_normalX;
            dY = _pushLength*_normalY;
            dZ = _pushLength*_normalZ;
        }
        
        return _reaction;
    }
    
    if (_pushLength == 0)
    {
        //Capsule axis is exactly on the edge
        var _pushX = _normalZ*_edgeY - _normalY*_edgeZ;
        var _pushY = _normalX*_edgeZ - _normalZ*_edgeX;
        var _pushZ = _normalY*_edgeX - _normalX*_edgeY;
        var _coeff = _capsuleRadius / point_distance_3d(0, 0, 0, _pushX, _pushY, _pushZ);
    }
    else
    {
        //Push out just enough so that the surface of the capsule is touching the triangle
        var _coeff = (_capsuleRadius - _pushLength) / _pushLength;
    }
    
    with(_reaction)
    {
        shape = _triangleShape;
        
        dX = _coeff*_pushX;
        dY = _coeff*_pushY;
        dZ = _coeff*_pushZ;
    }
    
    return _reaction;
}