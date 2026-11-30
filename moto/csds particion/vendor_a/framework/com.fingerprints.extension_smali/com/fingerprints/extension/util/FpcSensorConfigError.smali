.class public Lcom/fingerprints/extension/util/FpcSensorConfigError;
.super Ljava/lang/Object;
.source "FpcSensorConfigError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorConfigError;->mFpcError:I

    .line 43
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;
    .registers 2

    .line 46
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorConfigError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    move-result-object v0

    return-object v0
.end method
