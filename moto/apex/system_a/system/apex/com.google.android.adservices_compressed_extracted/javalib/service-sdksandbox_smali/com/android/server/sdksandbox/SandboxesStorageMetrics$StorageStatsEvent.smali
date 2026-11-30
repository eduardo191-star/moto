.class Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;
.super Ljava/lang/Object;
.source "SandboxesStorageMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SandboxesStorageMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StorageStatsEvent"
.end annotation


# instance fields
.field public mShared:Z

.field public mStorageKb:I

.field public mUid:I


# direct methods
.method constructor <init>(ZII)V
    .registers 4

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mShared:Z

    .line 103
    iput p2, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mStorageKb:I

    .line 104
    iput p3, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mUid:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 110
    :cond_4
    instance-of v1, p1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 111
    :cond_a
    check-cast p1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;

    .line 112
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mShared:Z

    iget-boolean v3, p1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mShared:Z

    if-ne v1, v3, :cond_1f

    iget v1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mStorageKb:I

    iget v3, p1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mStorageKb:I

    if-ne v1, v3, :cond_1f

    iget p0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mUid:I

    iget p1, p1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mUid:I

    if-ne p0, p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 117
    iget-boolean v0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mShared:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget v1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mStorageKb:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mUid:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
