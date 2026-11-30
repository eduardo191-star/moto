.class public Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;
.super Ljava/lang/Object;
.source "FpcSensorBioInterfaceError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;->mFpcError:I

    .line 46
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;
    .registers 2

    .line 49
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    move-result-object v0

    return-object v0
.end method
