.class public Lcom/fingerprints/extension/util/FpcSensorDriverError;
.super Ljava/lang/Object;
.source "FpcSensorDriverError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorDriverError;->mFpcError:I

    .line 88
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;
    .registers 2

    .line 91
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorDriverError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;

    move-result-object v0

    return-object v0
.end method
