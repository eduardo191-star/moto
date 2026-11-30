.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;
.super Ljava/lang/Object;
.source "SingleSimPolicyMemoryStore.java"


# instance fields
.field private mNotBlockedSlotId:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->mNotBlockedSlotId:I

    return-void
.end method


# virtual methods
.method public getNotBlockedSlotId()I
    .registers 1

    .line 18
    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->mNotBlockedSlotId:I

    return p0
.end method

.method public setNotBlockedSlotId(I)V
    .registers 2

    .line 22
    iput p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->mNotBlockedSlotId:I

    return-void
.end method
