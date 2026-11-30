.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 6
    .line 7
    check-cast p1, Ljava/util/List;

    .line 8
    .line 9
    invoke-interface {p1, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 10
    .line 11
    .line 12
    sget-boolean v2, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 13
    .line 14
    if-eqz v2, :cond_3a

    .line 15
    .line 16
    new-instance v2, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v3, "Performing a full sync (updated:"

    .line 19
    .line 20
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    move-object v3, v1

    .line 24
    check-cast v3, Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v3, ", deleted:"

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string v3, ") of CP2 contacts in AppSearch"

    .line 46
    .line 47
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    const-string v3, "ContactsIndexerUserInst"

    .line 55
    .line 56
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    :cond_3a
    iget-object v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerImpl:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 60
    .line 61
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 62
    .line 63
    check-cast v0, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 64
    .line 65
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    const-string v0, "contacts_keep_updating_on_error"

    .line 69
    .line 70
    const/4 v3, 0x1

    .line 71
    const-string v4, "appsearch"

    .line 72
    .line 73
    invoke-static {v4, v0, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    invoke-virtual {v2, v1, p1, p0, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->updatePersonCorpusAsync(Ljava/util/List;Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;Z)Ljava/util/concurrent/CompletableFuture;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0
.end method
