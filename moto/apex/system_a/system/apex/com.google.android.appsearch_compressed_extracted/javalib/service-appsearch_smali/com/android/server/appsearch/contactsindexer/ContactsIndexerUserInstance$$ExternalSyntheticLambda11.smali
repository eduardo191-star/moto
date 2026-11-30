.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_15

    .line 13
    .line 14
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 15
    .line 16
    invoke-virtual {p1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->reset()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->persistSettings()V

    .line 20
    .line 21
    .line 22
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->doCp2SyncFirstRun()V

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method
