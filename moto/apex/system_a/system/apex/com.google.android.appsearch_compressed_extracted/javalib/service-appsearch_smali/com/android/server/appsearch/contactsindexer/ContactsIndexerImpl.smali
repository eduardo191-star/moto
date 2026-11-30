.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COMMON_NEEDED_COLUMNS:[Ljava/lang/String;


# instance fields
.field public mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

.field public mContactDataHandler:Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;

.field public mContext:Landroid/content/Context;

.field public mProjection:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 1
    const-string v6, "starred"

    .line 2
    .line 3
    const-string v7, "contact_last_updated_timestamp"

    .line 4
    .line 5
    const-string v0, "contact_id"

    .line 6
    .line 7
    const-string v1, "lookup"

    .line 8
    .line 9
    const-string v2, "photo_thumb_uri"

    .line 10
    .line 11
    const-string v3, "display_name"

    .line 12
    .line 13
    const-string v4, "phonetic_name"

    .line 14
    .line 15
    const-string v5, "raw_contact_id"

    .line 16
    .line 17
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->COMMON_NEEDED_COLUMNS:[Ljava/lang/String;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public batchRemoveContactsAsync(Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;",
            "Z)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    iget v2, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeDeleted:I

    .line 11
    .line 12
    add-int/2addr v2, v1

    .line 13
    iput v2, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeDeleted:I

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    move v3, v2

    .line 17
    :goto_10
    if-ge v3, v1, :cond_32

    .line 18
    .line 19
    add-int/lit16 v4, v3, 0x1f4

    .line 20
    .line 21
    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    invoke-interface {p1, v3, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    new-instance v5, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;

    .line 30
    .line 31
    invoke-direct {v5, v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 32
    .line 33
    .line 34
    iput-object p0, v5, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 35
    .line 36
    iput-object v3, v5, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 37
    .line 38
    iput-object p2, v5, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 39
    .line 40
    iput-boolean p3, v5, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$3:Z

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v5}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    move v3, v4

    .line 50
    goto :goto_10

    .line 51
    :cond_32
    return-object v0
.end method

.method public final updatePersonCorpusAsync(Ljava/util/List;Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 7

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3, p4}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->batchRemoveContactsAsync(Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;Z)Ljava/util/concurrent/CompletableFuture;

    .line 5
    .line 6
    .line 7
    move-result-object p2

    .line 8
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda1;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p2, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 22
    .line 23
    .line 24
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 25
    .line 26
    iput-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 27
    .line 28
    iput-object p3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 29
    .line 30
    iput-boolean p4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$3:Z

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p2, v0}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0
.end method
