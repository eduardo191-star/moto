.class Landroid/widget/RemoteViews$RemoteCollectionCache$1;
.super Ljava/lang/Object;
.source "RemoteViews.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/widget/RemoteViews$RemoteCollectionCache;->getItemsFutureFromIntentWithTimeout(Landroid/content/Intent;I)Ljava/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$context:Landroid/content/Context;

.field final synthetic blacklist val$individualSize:I

.field final synthetic blacklist val$result:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method constructor blacklist <init>(ILandroid/content/Context;Ljava/util/concurrent/CompletableFuture;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1405
    iput p1, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$individualSize:I

    iput-object p2, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onNullBinding(Landroid/content/ComponentName;)V
    .registers 3
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 1430
    iget-object v0, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1431
    return-void
.end method

.method public whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "iBinder"    # Landroid/os/IBinder;

    .line 1411
    :try_start_0
    invoke-static {p2}, Lcom/android/internal/widget/IRemoteViewsFactory$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/widget/IRemoteViewsFactory;

    move-result-object v0

    iget v1, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$individualSize:I

    .line 1412
    invoke-interface {v0, v1}, Lcom/android/internal/widget/IRemoteViewsFactory;->getRemoteCollectionItems(I)Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_12
    .catchall {:try_start_0 .. :try_end_a} :catchall_10

    .line 1418
    .local v0, "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    iget-object v1, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1419
    goto :goto_2a

    .line 1418
    .end local v0    # "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    :catchall_10
    move-exception v0

    goto :goto_3b

    .line 1413
    :catch_12
    move-exception v0

    .line 1414
    .local v0, "re":Landroid/os/RemoteException;
    :try_start_13
    new-instance v1, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    invoke-direct {v1}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->build()Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v1

    .line 1415
    .local v1, "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    const-string v2, "RemoteViews"

    const-string v3, "Error getting collection items from the factory"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_23
    .catchall {:try_start_13 .. :try_end_23} :catchall_10

    .line 1418
    nop

    .end local v0    # "re":Landroid/os/RemoteException;
    iget-object v0, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1419
    move-object v0, v1

    .line 1421
    .end local v1    # "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    .local v0, "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    :goto_2a
    if-nez v0, :cond_35

    .line 1422
    new-instance v1, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    invoke-direct {v1}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->build()Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v0

    .line 1425
    :cond_35
    iget-object v1, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 1426
    return-void

    .line 1418
    .end local v0    # "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    :goto_3b
    iget-object v1, p0, Landroid/widget/RemoteViews$RemoteCollectionCache$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1419
    throw v0
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2
    .param p1, "componentName"    # Landroid/content/ComponentName;

    .line 1434
    return-void
.end method
