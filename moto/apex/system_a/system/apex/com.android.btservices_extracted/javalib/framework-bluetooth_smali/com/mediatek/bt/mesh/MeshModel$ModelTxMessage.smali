.class public Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;
.super Ljava/lang/Object;
.source "MeshModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/MeshModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ModelTxMessage"
.end annotation


# instance fields
.field private blacklist mAppKeyIndex:I

.field private blacklist mDst:I

.field private blacklist mDstAddrType:I

.field private blacklist mMsgOpCode:I

.field private blacklist mNetKeyIndex:I

.field private blacklist mSrc:I

.field private blacklist mTtl:I

.field private blacklist mVirtualUUID:[I

.field final synthetic blacklist this$0:Lcom/mediatek/bt/mesh/MeshModel;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAppKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mAppKeyIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mDst:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mMsgOpCode:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mNetKeyIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mSrc:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mTtl:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmAppKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mAppKeyIndex:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDst(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mDst:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDstAddrType(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mDstAddrType:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMsgOpCode(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mMsgOpCode:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNetKeyIndex(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mNetKeyIndex:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSrc(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mSrc:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTtl(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mTtl:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVirtualUUID(Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;[I)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->mVirtualUUID:[I

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/MeshModel;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/bt/mesh/MeshModel;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshModel$ModelTxMessage;->this$0:Lcom/mediatek/bt/mesh/MeshModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
