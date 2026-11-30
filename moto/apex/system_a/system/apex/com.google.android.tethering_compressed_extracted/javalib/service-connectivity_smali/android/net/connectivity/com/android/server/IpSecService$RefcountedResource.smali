.class public Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;
.super Ljava/lang/Object;
.source "IpSecService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RefcountedResource"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/net/connectivity/com/android/server/IpSecService$IResource;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/os/IBinder$DeathRecipient;"
    }
.end annotation


# instance fields
.field mBinder:Landroid/os/IBinder;

.field private final mChildren:Ljava/util/List;

.field mRefCount:I

.field private final mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/IpSecService;


# direct methods
.method varargs constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;Landroid/net/connectivity/com/android/server/IpSecService$IResource;Landroid/os/IBinder;[Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V
    .registers 9

    .line 218
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 215
    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    .line 219
    monitor-enter p1

    .line 220
    :try_start_9
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    .line 221
    new-instance p2, Ljava/util/ArrayList;

    array-length v1, p4

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mChildren:Ljava/util/List;

    .line 222
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mBinder:Landroid/os/IBinder;

    .line 224
    array-length p2, p4

    const/4 p3, 0x0

    move v1, p3

    :goto_18
    if-ge v1, p2, :cond_2b

    aget-object v2, p4, v1

    .line 225
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mChildren:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    iget v3, v2, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    add-int/2addr v3, v0

    iput v3, v2, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_29

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :catchall_29
    move-exception p0

    goto :goto_3a

    .line 230
    :cond_2b
    :try_start_2b
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mBinder:Landroid/os/IBinder;

    invoke-interface {p2, p0, p3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_30} :catch_31
    .catchall {:try_start_2b .. :try_end_30} :catchall_29

    goto :goto_38

    :catch_31
    move-exception p2

    .line 232
    :try_start_32
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->binderDied()V

    .line 233
    invoke-virtual {p2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 235
    :goto_38
    monitor-exit p1

    return-void

    :goto_3a
    monitor-exit p1
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_29

    throw p0
.end method


# virtual methods
.method public binderDied()V
    .registers 5

    .line 245
    const-string v0, "Failed to release resource: "

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    monitor-enter v1

    .line 247
    :try_start_5
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->userRelease()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_8} :catch_b
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_1d

    :catchall_9
    move-exception p0

    goto :goto_1f

    :catch_b
    move-exception p0

    .line 249
    :try_start_c
    const-string v2, "IpSecService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :goto_1d
    monitor-exit v1

    return-void

    :goto_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_9

    throw p0
.end method

.method public getResource()Landroid/net/connectivity/com/android/server/IpSecService$IResource;
    .registers 1

    .line 255
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    return-object p0
.end method

.method public releaseReference()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    if-lez v0, :cond_9

    return-void

    :cond_9
    if-ltz v0, :cond_2d

    .line 308
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/IpSecService$IResource;->freeUnderlyingResources()V

    .line 311
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mChildren:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    .line 312
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->releaseReference()V

    goto :goto_16

    .line 318
    :cond_26
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    return-void

    .line 303
    :cond_2d
    const-string p0, "Invalid operation - resource has already been released."

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{mResource="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 324
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    .line 325
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRefCount="

    .line 326
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mRefCount:I

    .line 327
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChildren="

    .line 328
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mChildren:Ljava/util/List;

    .line 329
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 330
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public userRelease()V
    .registers 3

    .line 273
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mBinder:Landroid/os/IBinder;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    .line 277
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    const/4 v0, 0x0

    .line 278
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mBinder:Landroid/os/IBinder;

    .line 280
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->mResource:Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/IpSecService$IResource;->invalidate()V

    .line 282
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->releaseReference()V

    return-void
.end method
