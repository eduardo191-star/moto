.class public final synthetic Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

.field public synthetic f$1:Landroid/app/appsearch/SearchResults;

.field public synthetic f$2:Ljava/util/List;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda9;->f$1:Landroid/app/appsearch/SearchResults;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda9;->f$2:Ljava/util/List;

    .line 6
    .line 7
    check-cast p1, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_13

    .line 14
    .line 15
    invoke-virtual {v0, v1, p0}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->collectDocumentIdsFromAllPagesAsync(Landroid/app/appsearch/SearchResults;Ljava/util/List;)Ljava/util/concurrent/CompletableFuture;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_13
    new-instance p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda11;

    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0
.end method
