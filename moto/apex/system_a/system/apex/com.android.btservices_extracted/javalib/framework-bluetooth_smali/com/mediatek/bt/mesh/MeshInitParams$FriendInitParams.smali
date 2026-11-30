.class public Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;
.super Ljava/lang/Object;
.source "MeshInitParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/mesh/MeshInitParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FriendInitParams"
.end annotation


# instance fields
.field private blacklist mLpnNumber:I

.field private blacklist mQueueSize:I

.field private blacklist mSubscriptionListSize:I

.field final synthetic blacklist this$0:Lcom/mediatek/bt/mesh/MeshInitParams;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/MeshInitParams;III)V
    .registers 5
    .param p1, "this$0"    # Lcom/mediatek/bt/mesh/MeshInitParams;
    .param p2, "lpnNumber"    # I
    .param p3, "queueSize"    # I
    .param p4, "subscriptionListSize"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->this$0:Lcom/mediatek/bt/mesh/MeshInitParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput p2, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mLpnNumber:I

    .line 148
    iput p3, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mQueueSize:I

    .line 149
    iput p4, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mSubscriptionListSize:I

    .line 150
    return-void
.end method


# virtual methods
.method public blacklist getLpnNumber()I
    .registers 2

    .line 153
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mLpnNumber:I

    return v0
.end method

.method public blacklist getQueueSize()I
    .registers 2

    .line 157
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mQueueSize:I

    return v0
.end method

.method public blacklist getSubscriptionListSize()I
    .registers 2

    .line 161
    iget v0, p0, Lcom/mediatek/bt/mesh/MeshInitParams$FriendInitParams;->mSubscriptionListSize:I

    return v0
.end method
