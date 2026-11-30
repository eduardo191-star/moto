.class public Lcom/fingerprints/extension/util/FpcClientError;
.super Ljava/lang/Object;
.source "FpcClientError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcClientError$Error;
    }
.end annotation


# instance fields
.field private mFpcError:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "fpcError"    # I

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput p1, p0, Lcom/fingerprints/extension/util/FpcClientError;->mFpcError:I

    .line 49
    return-void
.end method


# virtual methods
.method public getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcClientError$Error;
    .registers 2

    .line 52
    iget v0, p0, Lcom/fingerprints/extension/util/FpcClientError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcClientError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcClientError$Error;

    move-result-object v0

    return-object v0
.end method
