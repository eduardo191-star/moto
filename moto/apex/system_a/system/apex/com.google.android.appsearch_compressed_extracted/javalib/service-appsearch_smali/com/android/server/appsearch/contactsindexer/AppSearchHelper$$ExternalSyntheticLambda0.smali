.class public final synthetic Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->$r8$classId:I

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
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 5
    .line 6
    packed-switch v0, :pswitch_data_a8

    .line 7
    .line 8
    .line 9
    check-cast p0, Ljava/util/List;

    .line 10
    .line 11
    check-cast p1, Landroid/app/appsearch/AppSearchBatchResult;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    .line 18
    .line 19
    check-cast p0, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 26
    .line 27
    .line 28
    :goto_1b
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-ge v1, v2, :cond_31

    .line 33
    .line 34
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    check-cast v2, Landroid/app/appsearch/GenericDocument;

    .line 43
    .line 44
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    add-int/lit8 v1, v1, 0x1

    .line 48
    .line 49
    goto :goto_1b

    .line 50
    :cond_31
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :pswitch_36
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 56
    .line 57
    check-cast p1, Landroid/app/appsearch/AppSearchSession;

    .line 58
    .line 59
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 63
    .line 64
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 65
    .line 66
    .line 67
    const-string v1, ""

    .line 68
    .line 69
    filled-new-array {v1}, [Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-virtual {v0, v2}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    const-string v2, "builtin:Person"

    .line 78
    .line 79
    filled-new-array {v2}, [Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    invoke-virtual {v0, v3}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterSchemas([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 88
    .line 89
    invoke-virtual {v0, v2, v3}, Landroid/app/appsearch/SearchSpec$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    const/16 v2, 0x1f4

    .line 94
    .line 95
    invoke-virtual {v0, v2}, Landroid/app/appsearch/SearchSpec$Builder;->setResultCountPerPage(I)Landroid/app/appsearch/SearchSpec$Builder;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {p1, v1, v0}, Landroid/app/appsearch/AppSearchSession;->search(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchResults;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    .line 108
    .line 109
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->collectDocumentIdsFromAllPagesAsync(Landroid/app/appsearch/SearchResults;Ljava/util/List;)Ljava/util/concurrent/CompletableFuture;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;

    .line 117
    .line 118
    const/4 v2, 0x1

    .line 119
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 120
    .line 121
    .line 122
    iput-object p1, v1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 123
    .line 124
    iput-object v0, v1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 125
    .line 126
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    return-object p0

    .line 134
    :pswitch_85
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 135
    .line 136
    check-cast p1, Landroid/app/appsearch/AppSearchSession;

    .line 137
    .line 138
    invoke-virtual {p0, p1, v1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->setPersonSchemaAsync(Landroid/app/appsearch/AppSearchSession;Z)Ljava/util/concurrent/CompletableFuture;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda3;

    .line 143
    .line 144
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->handle(Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletableFuture;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;

    .line 152
    .line 153
    invoke-direct {v2, v1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 154
    .line 155
    .line 156
    iput-object p0, v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 157
    .line 158
    iput-object p1, v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 159
    .line 160
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    return-object p0

    .line 168
    nop

    .line 169
    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_85
        :pswitch_36
    .end packed-switch
.end method
