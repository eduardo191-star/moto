.class public Lcom/fingerprints/extension/util/FpcSensorInterfaceError;
.super Ljava/lang/Object;
.source "FpcSensorInterfaceError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput p1, p0, Lcom/fingerprints/extension/util/FpcSensorInterfaceError;->mFpcError:I

    .line 50
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;
    .registers 2

    .line 53
    iget v0, p0, Lcom/fingerprints/extension/util/FpcSensorInterfaceError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;

    move-result-object v0

    return-object v0
.end method
