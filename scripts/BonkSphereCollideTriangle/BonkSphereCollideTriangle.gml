// Feather disable all

/// @param sphere
/// @param triangle
/// @param [struct]

function BonkSphereCollideTriangle(_sphere, _triangle, _struct = undefined)
{
    with(_sphere)
    {
        var _sphereRadius = radius;
        var _sphereX = x;
        var _sphereY = y;
        var _sphereZ = z;
    }
    
    with(_triangle)
    {
        if (__matrix == undefined)
        {
            return __BonkSphereCollideTriangle(_sphereX, _sphereY, _sphereZ, _sphereRadius,
                                               self,
                                               x1, y1, z1,
                                               x2, y2, z2,
                                               x3, y3, z3,
                                               hardEdge12, hardEdge23, hardEdge31,
                                               _struct);
        }
        else
        {
            var _matrix = __matrix;
            
            matrix_transform_vertex(_matrix, x1, y1, z1, 1, _vector);
            var _x1 = _vector[0]; var _y1 = _vector[1]; var _z1 = _vector[2];
            
            matrix_transform_vertex(_matrix, x2, y2, z2, 1, _vector);
            var _x2 = _vector[0]; var _y2 = _vector[1]; var _z2 = _vector[2];
            
            matrix_transform_vertex(_matrix, x3, y3, z3, 1, _vector);
            var _x3 = _vector[0]; var _y3 = _vector[1]; var _z3 = _vector[2];
            
            return __BonkSphereCollideTriangle(_sphereX, _sphereY, _sphereZ, _sphereRadius,
                                               self,
                                               _x1, _y1, _z1,
                                               _x2, _y2, _z2,
                                               _x3, _y3, _z3,
                                               hardEdge12, hardEdge23, hardEdge31,
                                               _struct);
        }
    }
}