.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

.field public mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

.field public mPendingDiffContactBuilders:Ljava/util/List;

.field public mPendingIndexContacts:Ljava/util/List;

.field public mShouldKeepUpdatingOnError:Z


# virtual methods
.method public final add(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V
    .registers 6

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 5
    .line 6
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 10
    .line 11
    check-cast p1, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    const/16 v0, 0x32

    .line 18
    .line 19
    if-lt p1, v0, :cond_44

    .line 20
    .line 21
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 22
    .line 23
    new-instance v1, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 29
    .line 30
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 31
    .line 32
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;-><init>(I)V

    .line 36
    .line 37
    .line 38
    iput-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 39
    .line 40
    iput-object p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 41
    .line 42
    iput-object p2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 43
    .line 44
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;-><init>(I)V

    .line 54
    .line 55
    .line 56
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 57
    .line 58
    iput-object p2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 68
    .line 69
    :cond_44
    return-void
.end method

.method public final flushAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_10

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_42

    .line 16
    .line 17
    :cond_10
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 18
    .line 19
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    const/16 v2, 0x32

    .line 22
    .line 23
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 27
    .line 28
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 29
    .line 30
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;

    .line 31
    .line 32
    const/4 v3, 0x0

    .line 33
    invoke-direct {v2, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p0, v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 37
    .line 38
    iput-object v0, v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 39
    .line 40
    iput-object p1, v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;

    .line 50
    .line 51
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 55
    .line 56
    iput-object p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 57
    .line 58
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 66
    .line 67
    :cond_42
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 68
    .line 69
    const/4 v0, 0x0

    .line 70
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    iput-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 75
    .line 76
    return-object p1
.end method

.method public final flushPendingIndexAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-lez v0, :cond_63

    .line 10
    .line 11
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 14
    .line 15
    iget-boolean v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mShouldKeepUpdatingOnError:Z

    .line 16
    .line 17
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    sget-boolean v3, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 24
    .line 25
    if-eqz v3, :cond_39

    .line 26
    .line 27
    new-instance v3, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v4, "Indexing "

    .line 30
    .line 31
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    move-object v4, v1

    .line 35
    check-cast v4, Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string v4, " contacts into AppSearch"

    .line 45
    .line 46
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    const-string v4, "ContactsIndexerAppSearc"

    .line 54
    .line 55
    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    :cond_39
    new-instance v3, Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 59
    .line 60
    invoke-direct {v3}, Landroid/app/appsearch/PutDocumentsRequest$Builder;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v3, v1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->addGenericDocuments(Ljava/util/Collection;)Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->build()Landroid/app/appsearch/PutDocumentsRequest;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    iget-object v3, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mAppSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    .line 72
    .line 73
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;

    .line 74
    .line 75
    const/4 v5, 0x1

    .line 76
    invoke-direct {v4, v5}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 77
    .line 78
    .line 79
    iput-object v0, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 80
    .line 81
    iput-object v1, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 82
    .line 83
    iput-object p1, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 84
    .line 85
    iput-boolean v2, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 86
    .line 87
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v3, v4}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 95
    .line 96
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 97
    .line 98
    .line 99
    return-object p1

    .line 100
    :cond_63
    const/4 p0, 0x0

    .line 101
    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    return-object p0
.end method

.method public getPendingDiffContactsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getPendingIndexContactsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final performDiffAsync(Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;
    .registers 10

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    check-cast p1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-ge v1, v2, :cond_20

    .line 18
    .line 19
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    check-cast v2, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;

    .line 24
    .line 25
    iget-object v2, v2, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mId:Ljava/lang/String;

    .line 26
    .line 27
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_c

    .line 33
    :cond_20
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 34
    .line 35
    iget-boolean v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mShouldKeepUpdatingOnError:Z

    .line 36
    .line 37
    new-instance v3, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    .line 38
    .line 39
    const-string v4, ""

    .line 40
    .line 41
    invoke-direct {v3, v4}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    const-string v4, "fingerprint"

    .line 45
    .line 46
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    const-string v5, "builtin:Person"

    .line 51
    .line 52
    invoke-virtual {v3, v5, v4}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-virtual {v3, v0}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addIds(Ljava/util/Collection;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-virtual {v3}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    iget-object v4, v1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mAppSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    .line 68
    .line 69
    new-instance v5, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;

    .line 70
    .line 71
    const/4 v6, 0x2

    .line 72
    invoke-direct {v5, v6}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 73
    .line 74
    .line 75
    iput-object v1, v5, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 76
    .line 77
    iput-object v3, v5, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 78
    .line 79
    iput-object p2, v5, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 80
    .line 81
    iput-boolean v2, v5, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 82
    .line 83
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v4, v5}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;

    .line 91
    .line 92
    invoke-direct {v2, v6}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 93
    .line 94
    .line 95
    iput-object v0, v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 96
    .line 97
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;

    .line 105
    .line 106
    invoke-direct {v1, v6}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;-><init>(I)V

    .line 107
    .line 108
    .line 109
    iput-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 110
    .line 111
    iput-object p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 112
    .line 113
    iput-object p2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 114
    .line 115
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    return-object p0
.end method
