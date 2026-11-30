.class public final Lcom/android/server/appsearch/observer/AppSearchObserverProxy;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/app/appsearch/observer/ObserverCallback;


# instance fields
.field public mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    if-ne p0, p1, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p1, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 6
    .line 7
    if-nez v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    check-cast p1, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 14
    .line 15
    invoke-interface {p0}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->asBinder()Landroid/os/IBinder;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    iget-object p1, p1, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 20
    .line 21
    invoke-interface {p1}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->asBinder()Landroid/os/IBinder;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->asBinder()Landroid/os/IBinder;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final onDocumentChanged(Landroid/app/appsearch/observer/DocumentChangeInfo;)V
    .registers 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getDatabaseName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getNamespace()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getSchemaName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    new-instance v5, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getChangedDocumentIds()Ljava/util/Set;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-direct {v5, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 26
    .line 27
    .line 28
    invoke-interface/range {v0 .. v5}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->onDocumentChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :catch_1f
    move-exception v0

    .line 33
    move-object p0, v0

    .line 34
    const-string p1, "AppSearchObserverProxy"

    .line 35
    .line 36
    const-string v0, "AppSearchObserver failed to fire; stub disconnected"

    .line 37
    .line 38
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final onSchemaChanged(Landroid/app/appsearch/observer/SchemaChangeInfo;)V
    .registers 5

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/app/appsearch/observer/SchemaChangeInfo;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p1}, Landroid/app/appsearch/observer/SchemaChangeInfo;->getDatabaseName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    new-instance v2, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/appsearch/observer/SchemaChangeInfo;->getChangedSchemaNames()Ljava/util/Set;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p0, v0, v1, v2}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->onSchemaChanged(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_16} :catch_17

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_17
    move-exception p0

    .line 25
    const-string p1, "AppSearchObserverProxy"

    .line 26
    .line 27
    const-string v0, "AppSearchObserver failed to fire; stub disconnected"

    .line 28
    .line 29
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 30
    .line 31
    .line 32
    return-void
.end method
