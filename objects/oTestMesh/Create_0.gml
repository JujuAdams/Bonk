DotobjSetTransformOnLoad(true);
DotobjSetReverseTriangles(true);
model = DotobjModelLoadFile("cube.obj");

meshData = new BonkMeshData(1, 1, 1);
meshData.AddVertexBuffer(model.GetVertexBufferArray(), DotobjGetVertexFormat());

//matrix = matrix_multiply(matrix_build(0,0,0,   0,0,0,   100, 1, 100), matrix_build(0,0,0,   30, 30, 45,   1,1,1));
matrix = matrix_build(x, y, 0,    30, 30, 30,   100, 100, 100);
shape = new BonkStructMesh(matrix, meshData);