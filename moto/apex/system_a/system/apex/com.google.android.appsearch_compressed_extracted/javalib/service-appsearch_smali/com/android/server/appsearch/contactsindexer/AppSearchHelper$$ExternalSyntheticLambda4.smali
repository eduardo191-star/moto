.class public final synthetic Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;

.field public synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_42

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Landroid/app/appsearch/SearchResults;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ljava/util/List;

    .line 13
    .line 14
    check-cast p1, Ljava/lang/Boolean;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResults;->close()V

    .line 17
    .line 18
    .line 19
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda10;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda10;->f$0:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 27
    .line 28
    .line 29
    invoke-static {p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    :pswitch_21
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 37
    .line 38
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Landroid/app/appsearch/AppSearchSession;

    .line 41
    .line 42
    check-cast p1, Ljava/lang/Boolean;

    .line 43
    .line 44
    iget-object v1, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mDataLikelyWipedDuringInitFuture:Ljava/util/concurrent/CompletableFuture;

    .line 45
    .line 46
    invoke-virtual {v1, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    if-eqz p1, :cond_3c

    .line 54
    .line 55
    const/4 p1, 0x1

    .line 56
    invoke-virtual {v0, p0, p1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->setPersonSchemaAsync(Landroid/app/appsearch/AppSearchSession;Z)Ljava/util/concurrent/CompletableFuture;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    goto :goto_40

    .line 61
    :cond_3c
    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    :goto_40
    return-object p0

    .line 66
    nop

    .line 67
    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_21
    .end packed-switch
.end method
