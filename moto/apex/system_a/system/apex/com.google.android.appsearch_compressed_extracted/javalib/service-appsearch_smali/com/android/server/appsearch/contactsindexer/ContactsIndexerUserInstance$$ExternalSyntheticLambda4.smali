.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    const-string v1, "ContactsIndexerUserInst"

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_7e

    .line 8
    .line 9
    .line 10
    check-cast p0, Ljava/lang/Runnable;

    .line 11
    .line 12
    :try_start_b
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_e} :catch_f

    .line 13
    .line 14
    .line 15
    goto :goto_15

    .line 16
    :catch_f
    move-exception p0

    .line 17
    const-string v0, "ContactsIndexerUserInstance.executeOnSingleThreadedExecutor() failed "

    .line 18
    .line 19
    invoke-static {v1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    :goto_15
    return-void

    .line 23
    :pswitch_16
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->handleDeltaUpdate()V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_1c
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 30
    .line 31
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 32
    .line 33
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mDataLikelyWipedDuringInitFuture:Ljava/util/concurrent/CompletableFuture;

    .line 34
    .line 35
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda11;

    .line 36
    .line 37
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;

    .line 50
    .line 51
    const/4 v1, 0x2

    .line 52
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;-><init>(I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :pswitch_3a
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 60
    .line 61
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 62
    .line 63
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 64
    .line 65
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 66
    .line 67
    .line 68
    :try_start_43
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 69
    .line 70
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->loadInto(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_48} :catch_49

    .line 71
    .line 72
    .line 73
    goto :goto_56

    .line 74
    :catch_49
    move-exception p0

    .line 75
    instance-of v2, p0, Ljava/io/FileNotFoundException;

    .line 76
    .line 77
    if-nez v2, :cond_53

    .line 78
    .line 79
    const-string v2, "Failed to load settings from disk"

    .line 80
    .line 81
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    .line 83
    .line 84
    :cond_53
    invoke-virtual {v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->reset()V

    .line 85
    .line 86
    .line 87
    :goto_56
    return-void

    .line 88
    :pswitch_57
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 89
    .line 90
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 91
    .line 92
    invoke-direct {v0}, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;-><init>()V

    .line 93
    .line 94
    .line 95
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 96
    .line 97
    check-cast v1, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 98
    .line 99
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 100
    .line 101
    .line 102
    const-string v1, "contacts_indexer_delta_update_limit"

    .line 103
    .line 104
    const/16 v2, 0x3e8

    .line 105
    .line 106
    const-string v3, "appsearch"

    .line 107
    .line 108
    invoke-static {v3, v1, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    .line 109
    .line 110
    .line 111
    move-result v1

    .line 112
    invoke-virtual {p0, v1, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->doDeltaUpdateAsync(ILcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;

    .line 117
    .line 118
    const/4 v1, 0x1

    .line 119
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;-><init>(I)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    nop

    .line 127
    :pswitch_data_7e
    .packed-switch 0x0
        :pswitch_57
        :pswitch_3a
        :pswitch_1c
        :pswitch_16
    .end packed-switch
.end method
