.class public Lcom/fingerprints/extension/util/FpcSensorSettingsError;
.super Ljava/lang/Object;
.source "FpcSensorSettingsError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorSettingsError;->mFpcError:I

    .line 58
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;
    .registers 2

    .line 61
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorSettingsError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    move-result-object v0

    return-object v0
.end method
