.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

.field public synthetic f$1:Landroid/os/CancellationSignal;


# virtual methods
.method public final run()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda8;->f$1:Landroid/os/CancellationSignal;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 9
    .line 10
    invoke-direct {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;-><init>()V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->doFullUpdateInternalAsync(Landroid/os/CancellationSignal;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 17
    .line 18
    .line 19
    iget-object v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 20
    .line 21
    invoke-virtual {v2}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    iget-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 26
    .line 27
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    const-string p0, "contacts_full_update_interval_millis"

    .line 33
    .line 34
    const-wide v0, 0x9a7ec800L

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    const-string v4, "appsearch"

    .line 40
    .line 41
    invoke-static {v4, p0, v0, v1}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 42
    .line 43
    .line 44
    move-result-wide v6

    .line 45
    const/4 v4, 0x1

    .line 46
    const/4 v5, 0x1

    .line 47
    invoke-static/range {v2 .. v7}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V

    .line 48
    .line 49
    .line 50
    return-void
.end method
