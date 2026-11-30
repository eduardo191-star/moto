.class public Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;
.super Ljava/lang/Object;
.source "MeshInitParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/MeshInitParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ProvisioneeParams"
.end annotation


# instance fields
.field private blacklist mAlgorithms:I

.field private blacklist mInputOobAction:I

.field private blacklist mInputOobSize:I

.field private blacklist mNumberOfElements:I

.field private blacklist mOutputOobAction:I

.field private blacklist mOutputOobSize:I

.field private blacklist mPublicKeyType:I

.field private blacklist mStaticOobType:I

.field final synthetic blacklist this$0:Lcom/mediatek/bt/mesh/MeshInitParams;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/MeshInitParams;IIIIIIII)V
    .registers 10
    .param p1, "this$0"    # Lcom/mediatek/bt/mesh/MeshInitParams;
    .param p2, "numberOfElements"    # I
    .param p3, "algorithms"    # I
    .param p4, "publicKeyType"    # I
    .param p5, "staticOobType"    # I
    .param p6, "outputOobSize"    # I
    .param p7, "outputOobAction"    # I
    .param p8, "inputOobSize"    # I
    .param p9, "inputOobAction"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->this$0:Lcom/mediatek/bt/mesh/MeshInitParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput p2, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mNumberOfElements:I

    .line 99
    iput p3, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mAlgorithms:I

    .line 100
    iput p4, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mPublicKeyType:I

    .line 101
    iput p5, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mStaticOobType:I

    .line 102
    iput p6, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mOutputOobSize:I

    .line 103
    iput p7, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mOutputOobAction:I

    .line 104
    iput p8, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mInputOobSize:I

    .line 105
    iput p9, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mInputOobAction:I

    .line 106
    return-void
.end method


# virtual methods
.method public blacklist getAlgorithms()I
    .registers 2

    .line 113
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mAlgorithms:I

    return v0
.end method

.method public blacklist getInputOobAction()I
    .registers 2

    .line 137
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mInputOobAction:I

    return v0
.end method

.method public blacklist getInputOobSize()I
    .registers 2

    .line 133
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mInputOobSize:I

    return v0
.end method

.method public blacklist getNumberOfElements()I
    .registers 2

    .line 109
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mNumberOfElements:I

    return v0
.end method

.method public blacklist getOutputOobAction()I
    .registers 2

    .line 129
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mOutputOobAction:I

    return v0
.end method

.method public blacklist getOutputOobSize()I
    .registers 2

    .line 125
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mOutputOobSize:I

    return v0
.end method

.method public blacklist getPublicKeyType()I
    .registers 2

    .line 117
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mPublicKeyType:I

    return v0
.end method

.method public blacklist getStaticOobType()I
    .registers 2

    .line 121
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$ProvisioneeParams;->mStaticOobType:I

    return v0
.end method
