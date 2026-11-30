.class public final synthetic Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

.field public synthetic f$1:Ljava/lang/Object;

.field public synthetic f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

.field public synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->$r8$classId:I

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
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_78

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 11
    .line 12
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 13
    .line 14
    iget-boolean p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 15
    .line 16
    check-cast p1, Landroid/app/appsearch/AppSearchSession;

    .line 17
    .line 18
    new-instance v3, Ljava/util/concurrent/CompletableFuture;

    .line 19
    .line 20
    invoke-direct {v3}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 24
    .line 25
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;

    .line 26
    .line 27
    const/4 v5, 0x2

    .line 28
    invoke-direct {v4, v5}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;-><init>(I)V

    .line 29
    .line 30
    .line 31
    iput-object v3, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 32
    .line 33
    iput-object v2, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 34
    .line 35
    iput-boolean p0, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, v1, v0, v4}, Landroid/app/appsearch/AppSearchSession;->getByDocumentId(Landroid/app/appsearch/GetByDocumentIdRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    .line 41
    .line 42
    .line 43
    return-object v3

    .line 44
    :pswitch_2b
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 45
    .line 46
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v1, Landroid/app/appsearch/PutDocumentsRequest;

    .line 49
    .line 50
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 51
    .line 52
    iget-boolean p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 53
    .line 54
    check-cast p1, Landroid/app/appsearch/AppSearchSession;

    .line 55
    .line 56
    new-instance v3, Ljava/util/concurrent/CompletableFuture;

    .line 57
    .line 58
    invoke-direct {v3}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 59
    .line 60
    .line 61
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 62
    .line 63
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;

    .line 64
    .line 65
    const/4 v5, 0x0

    .line 66
    invoke-direct {v4, v5}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object v2, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 70
    .line 71
    iput-object v3, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 72
    .line 73
    iput-boolean p0, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, v1, v0, v4}, Landroid/app/appsearch/AppSearchSession;->put(Landroid/app/appsearch/PutDocumentsRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    .line 79
    .line 80
    .line 81
    return-object v3

    .line 82
    :pswitch_51
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 83
    .line 84
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v1, Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 87
    .line 88
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 89
    .line 90
    iget-boolean p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 91
    .line 92
    check-cast p1, Landroid/app/appsearch/AppSearchSession;

    .line 93
    .line 94
    new-instance v3, Ljava/util/concurrent/CompletableFuture;

    .line 95
    .line 96
    invoke-direct {v3}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 97
    .line 98
    .line 99
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 100
    .line 101
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;

    .line 102
    .line 103
    const/4 v5, 0x1

    .line 104
    invoke-direct {v4, v5}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v2, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 108
    .line 109
    iput-object v3, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 110
    .line 111
    iput-boolean p0, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 112
    .line 113
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1, v1, v0, v4}, Landroid/app/appsearch/AppSearchSession;->remove(Landroid/app/appsearch/RemoveByDocumentIdRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    .line 117
    .line 118
    .line 119
    return-object v3

    .line 120
    nop

    .line 121
    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_51
        :pswitch_2b
    .end packed-switch
.end method
