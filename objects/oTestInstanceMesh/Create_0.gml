DotobjSetTransformOnLoad(true);
DotobjSetReverseTriangles(true);
model = DotobjModelLoadFile("cube.obj");

meshData = new BonkMeshData(1, 1, 1);
meshData.AddVertexBuffer(model.GetVertexBufferArray(), DotobjGetVertexFormat());

matrix = matrix_build(x, y, 0,    30, 30, 30,   100, 100, 100);
BonkSetupMesh(matrix, meshData);