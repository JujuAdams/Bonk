function __UggMatrixPop()
{
    static _oldMatrix = __Ugg().__oldMatrix;
    matrix_set(matrix_world, _oldMatrix);
}