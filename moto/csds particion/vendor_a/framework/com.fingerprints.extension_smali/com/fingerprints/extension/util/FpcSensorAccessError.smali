.class public Lcom/fingerprints/extension/util/FpcSensorAccessError;
.super Ljava/lang/Object;
.source "FpcSensorAccessError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorAccessError;->mFpcError:I

    .line 63
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;
    .registers 2

    .line 66
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorAccessError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    move-result-object v0

    return-object v0
.end method

.method public isNoSensorConnectedError(I)Z
    .registers 3
    .param p1, "errorCode"    # I

    .line 70
    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_POLL_IRQ:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ordinal()I

    move-result v0

    if-lt p1, v0, :cond_12

    sget-object v0, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ACCESS_ERROR_READ_HW_ID:Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    .line 71
    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->ordinal()I

    move-result v0

    if-gt p1, v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 70
    :goto_13
    return v0
.end method
