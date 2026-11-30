.class abstract Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
.super Ljava/lang/Object;
.source "IpSecService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/IpSecService$IResource;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "OwnedResourceRecord"
.end annotation


# instance fields
.field final mPid:I

.field protected final mResourceId:I

.field final mUid:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/IpSecService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;I)V
    .registers 3

    .line 514
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    .line 515
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    if-eq p2, p1, :cond_1e

    .line 519
    iput p2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    .line 520
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mPid:I

    .line 521
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    .line 523
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->take()V

    return-void

    .line 517
    :cond_1e
    const-string p0, "Resource ID must not be INVALID_RESOURCE_ID"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method protected abstract getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
.end method

.method protected getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;
    .registers 2

    .line 531
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{mResourceId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 543
    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    .line 544
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pid="

    .line 545
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mPid:I

    .line 546
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uid="

    .line 547
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    .line 548
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 549
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
