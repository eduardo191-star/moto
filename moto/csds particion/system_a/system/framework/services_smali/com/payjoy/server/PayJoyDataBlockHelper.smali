.class public Lcom/payjoy/server/PayJoyDataBlockHelper;
.super Ljava/lang/Object;
.source "PayJoyDataBlockHelper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static readFromFrp(IILandroid/content/Context;)[B
    .registers 5
    .param p0, "offset"    # I
    .param p1, "len"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 13
    nop

    .line 14
    const-string v0, "persistent_data_block"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/persistentdata/PersistentDataBlockManager;

    .line 15
    .local v0, "manager":Landroid/service/persistentdata/PersistentDataBlockManager;
    if-nez v0, :cond_d

    .line 16
    const/4 v1, 0x0

    return-object v1

    .line 18
    :cond_d
    invoke-virtual {v0, p0, p1}, Landroid/service/persistentdata/PersistentDataBlockManager;->readPayJoyPersistentData(II)[B

    move-result-object v1

    return-object v1
.end method

.method protected static readFromRPMB(IILandroid/content/Context;)[B
    .registers 5
    .param p0, "offset"    # I
    .param p1, "len"    # I
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/payjoy/server/AccessException;

    const-string v1, "RPMB not supported"

    invoke-direct {v0, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected static writeToFrp(I[BLandroid/content/Context;)I
    .registers 5
    .param p0, "offset"    # I
    .param p1, "data"    # [B
    .param p2, "context"    # Landroid/content/Context;

    .line 22
    nop

    .line 23
    const-string v0, "persistent_data_block"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/persistentdata/PersistentDataBlockManager;

    .line 24
    .local v0, "manager":Landroid/service/persistentdata/PersistentDataBlockManager;
    if-nez v0, :cond_d

    .line 25
    const/4 v1, -0x1

    return v1

    .line 27
    :cond_d
    invoke-virtual {v0, p0, p1}, Landroid/service/persistentdata/PersistentDataBlockManager;->writePayJoyPersistentData(I[B)I

    move-result v1

    return v1
.end method

.method protected static writeToRPMB(I[BLandroid/content/Context;)I
    .registers 5
    .param p0, "offset"    # I
    .param p1, "data"    # [B
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 35
    new-instance v0, Lcom/payjoy/server/AccessException;

    const-string v1, "RPMB not supported"

    invoke-direct {v0, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
