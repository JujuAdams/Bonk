/// @param matrix

function __UggMatrixPush(_matrix)
{
    static _oldMatrix = __Ugg().__oldMatrix;
    static _workingMatrix = matrix_build_identity();
    
    matrix_get(matrix_world, _oldMatrix);
    matrix_multiply(_matrix, _oldMatrix, _workingMatrix);
    matrix_set(matrix_world, _workingMatrix);
}