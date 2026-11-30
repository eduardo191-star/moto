.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->$r8$classId:I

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
    .registers 12

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_8c

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 11
    .line 12
    check-cast p1, Ljava/util/List;

    .line 13
    .line 14
    new-instance v2, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 21
    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    :goto_17
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    const/4 v5, 0x0

    .line 29
    if-ge v3, v4, :cond_68

    .line 30
    .line 31
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    check-cast v4, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;

    .line 36
    .line 37
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v6

    .line 41
    check-cast v6, Landroid/app/appsearch/GenericDocument;

    .line 42
    .line 43
    const-string v7, "fingerprint"

    .line 44
    .line 45
    if-eqz v6, :cond_32

    .line 46
    .line 47
    invoke-virtual {v6, v7}, Landroid/app/appsearch/GenericDocument;->getPropertyBytes(Ljava/lang/String;)[B

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    :cond_32
    if-eqz v6, :cond_39

    .line 52
    .line 53
    invoke-virtual {v6}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 54
    .line 55
    .line 56
    move-result-wide v8

    .line 57
    goto :goto_3b

    .line 58
    :cond_39
    const-wide/16 v8, -0x1

    .line 59
    .line 60
    :goto_3b
    if-eqz v5, :cond_58

    .line 61
    .line 62
    iput-wide v8, v4, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mCreationTimestampMillis:J

    .line 63
    .line 64
    invoke-virtual {v4}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->buildPerson()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    invoke-virtual {v4, v7}, Landroid/app/appsearch/GenericDocument;->getPropertyBytes(Ljava/lang/String;)[B

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    invoke-static {v6, v5}, Ljava/util/Arrays;->equals([B[B)Z

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    if-nez v5, :cond_51

    .line 77
    .line 78
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    goto :goto_65

    .line 82
    :cond_51
    iget v4, p0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSkippedCount:I

    .line 83
    .line 84
    add-int/lit8 v4, v4, 0x1

    .line 85
    .line 86
    iput v4, p0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSkippedCount:I

    .line 87
    .line 88
    goto :goto_65

    .line 89
    :cond_58
    iget v5, p0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mNewContactsToBeUpdated:I

    .line 90
    .line 91
    add-int/lit8 v5, v5, 0x1

    .line 92
    .line 93
    iput v5, p0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mNewContactsToBeUpdated:I

    .line 94
    .line 95
    invoke-virtual {v4}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->buildPerson()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    :goto_65
    add-int/lit8 v3, v3, 0x1

    .line 103
    .line 104
    goto :goto_17

    .line 105
    :cond_68
    iget-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 106
    .line 107
    invoke-interface {p0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 108
    .line 109
    .line 110
    invoke-static {v5}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0

    .line 115
    :pswitch_72
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 116
    .line 117
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 118
    .line 119
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 120
    .line 121
    check-cast p1, Ljava/lang/Void;

    .line 122
    .line 123
    invoke-virtual {v0, v1, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->performDiffAsync(Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    return-object p0

    .line 128
    :pswitch_7f
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 129
    .line 130
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 131
    .line 132
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 133
    .line 134
    check-cast p1, Ljava/lang/Void;

    .line 135
    .line 136
    invoke-virtual {v0, v1, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->performDiffAsync(Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    return-object p0

    .line 141
    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_72
    .end packed-switch
.end method
