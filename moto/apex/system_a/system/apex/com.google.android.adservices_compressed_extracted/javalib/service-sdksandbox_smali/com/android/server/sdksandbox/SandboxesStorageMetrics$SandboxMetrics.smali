.class Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;
.super Ljava/lang/Object;
.source "SandboxesStorageMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SandboxesStorageMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SandboxMetrics"
.end annotation


# instance fields
.field public mPrivateKb:I

.field public mSharedKb:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput p1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;->mSharedKb:I

    .line 67
    iput p2, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;->mPrivateKb:I

    return-void
.end method
