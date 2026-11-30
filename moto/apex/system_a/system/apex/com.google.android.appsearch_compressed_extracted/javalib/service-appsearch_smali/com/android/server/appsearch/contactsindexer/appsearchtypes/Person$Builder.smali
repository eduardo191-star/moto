.class public final Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;
.super Landroid/app/appsearch/GenericDocument$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAdditionalNameTypes:Ljava/util/List;

.field public final mAdditionalNames:Ljava/util/List;

.field public final mAffiliations:Ljava/util/List;

.field public final mContactPoints:Ljava/util/List;

.field public final mNotes:Ljava/util/List;

.field public final mRelations:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    const-string v1, "builtin:Person"

    .line 4
    .line 5
    invoke-direct {p0, v0, p1, v1}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance p1, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 14
    .line 15
    new-instance p1, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNames:Ljava/util/List;

    .line 21
    .line 22
    new-instance p1, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAffiliations:Ljava/util/List;

    .line 28
    .line 29
    new-instance p1, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mRelations:Ljava/util/List;

    .line 35
    .line 36
    new-instance p1, Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 39
    .line 40
    .line 41
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mNotes:Ljava/util/List;

    .line 42
    .line 43
    new-instance p1, Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 46
    .line 47
    .line 48
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mContactPoints:Ljava/util/List;

    .line 49
    .line 50
    const-string p1, "name"

    .line 51
    .line 52
    filled-new-array {p2}, [Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    invoke-virtual {p0, p1, p2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 57
    .line 58
    .line 59
    return-void
.end method


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 162
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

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
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNames:Ljava/util/List;

    .line 10
    .line 11
    check-cast v1, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, 0x0

    .line 18
    if-ne v0, v1, :cond_15

    .line 19
    .line 20
    const/4 v0, 0x1

    .line 21
    goto :goto_16

    .line 22
    :cond_15
    move v0, v2

    .line 23
    :goto_16
    if-eqz v0, :cond_9a

    .line 24
    .line 25
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 26
    .line 27
    check-cast v0, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    new-array v0, v0, [J

    .line 34
    .line 35
    move v1, v2

    .line 36
    :goto_23
    iget-object v3, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 37
    .line 38
    check-cast v3, Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    if-ge v1, v3, :cond_40

    .line 45
    .line 46
    iget-object v3, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 47
    .line 48
    check-cast v3, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    check-cast v3, Ljava/lang/Long;

    .line 55
    .line 56
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 57
    .line 58
    .line 59
    move-result-wide v3

    .line 60
    aput-wide v3, v0, v1

    .line 61
    .line 62
    add-int/lit8 v1, v1, 0x1

    .line 63
    .line 64
    goto :goto_23

    .line 65
    :cond_40
    const-string v1, "additionalNameTypes"

    .line 66
    .line 67
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 68
    .line 69
    .line 70
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNames:Ljava/util/List;

    .line 71
    .line 72
    new-array v1, v2, [Ljava/lang/String;

    .line 73
    .line 74
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    check-cast v0, [Ljava/lang/String;

    .line 79
    .line 80
    const-string v1, "additionalNames"

    .line 81
    .line 82
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 83
    .line 84
    .line 85
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAffiliations:Ljava/util/List;

    .line 86
    .line 87
    new-array v1, v2, [Ljava/lang/String;

    .line 88
    .line 89
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, [Ljava/lang/String;

    .line 94
    .line 95
    const-string v1, "affiliations"

    .line 96
    .line 97
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 98
    .line 99
    .line 100
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mRelations:Ljava/util/List;

    .line 101
    .line 102
    new-array v1, v2, [Ljava/lang/String;

    .line 103
    .line 104
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    check-cast v0, [Ljava/lang/String;

    .line 109
    .line 110
    const-string v1, "relations"

    .line 111
    .line 112
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 113
    .line 114
    .line 115
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mNotes:Ljava/util/List;

    .line 116
    .line 117
    new-array v1, v2, [Ljava/lang/String;

    .line 118
    .line 119
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, [Ljava/lang/String;

    .line 124
    .line 125
    const-string v1, "notes"

    .line 126
    .line 127
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 128
    .line 129
    .line 130
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mContactPoints:Ljava/util/List;

    .line 131
    .line 132
    new-array v1, v2, [Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint;

    .line 133
    .line 134
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    check-cast v0, [Landroid/app/appsearch/GenericDocument;

    .line 139
    .line 140
    const-string v1, "contactPoints"

    .line 141
    .line 142
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 143
    .line 144
    .line 145
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;

    .line 146
    .line 147
    invoke-super {p0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 152
    .line 153
    .line 154
    return-object v0

    .line 155
    :cond_9a
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 156
    .line 157
    const/4 v0, 0x0

    .line 158
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    throw p0
.end method
