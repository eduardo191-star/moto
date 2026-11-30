.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/indexer/IndexerLocalService;


# instance fields
.field public synthetic this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;


# virtual methods
.method public final doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->-$$Nest$fgetmContactsIndexersLocked(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    monitor-enter v0

    .line 8
    :try_start_7
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 9
    .line 10
    invoke-static {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->-$$Nest$fgetmContactsIndexersLocked(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 19
    .line 20
    if-eqz p0, :cond_24

    .line 21
    .line 22
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;

    .line 23
    .line 24
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 28
    .line 29
    iput-object p2, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;->f$1:Landroid/os/CancellationSignal;

    .line 30
    .line 31
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 35
    .line 36
    .line 37
    :cond_24
    monitor-exit v0

    .line 38
    return-void

    .line 39
    :catchall_26
    move-exception p0

    .line 40
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_26

    .line 41
    throw p0
.end method
