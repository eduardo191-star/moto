.class public abstract Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mDataColumns:[Ljava/lang/String;

.field public final mLabelColumn:Ljava/lang/String;

.field public final mResources:Landroid/content/res/Resources;

.field public final mTypeColumn:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;[Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mResources:Landroid/content/res/Resources;

    .line 8
    .line 9
    iput-object p2, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mDataColumns:[Ljava/lang/String;

    .line 10
    .line 11
    const-string p1, "data2"

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mTypeColumn:Ljava/lang/String;

    .line 14
    .line 15
    const-string p1, "data3"

    .line 16
    .line 17
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mLabelColumn:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public abstract addContactPointData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Ljava/lang/String;Ljava/util/Map;)V
.end method

.method public final addData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Landroid/database/Cursor;)V
    .registers 9

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mDataColumns:[Ljava/lang/String;

    .line 7
    .line 8
    array-length v2, v1

    .line 9
    invoke-direct {v0, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    move v3, v2

    .line 14
    :goto_d
    array-length v4, v1

    .line 15
    if-ge v3, v4, :cond_24

    .line 16
    .line 17
    aget-object v4, v1, v3

    .line 18
    .line 19
    invoke-static {p2, v4}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    if-nez v5, :cond_21

    .line 28
    .line 29
    aget-object v5, v1, v3

    .line 30
    .line 31
    invoke-virtual {v0, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    :cond_21
    add-int/lit8 v3, v3, 0x1

    .line 35
    .line 36
    goto :goto_d

    .line 37
    :cond_24
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-nez v1, :cond_4a

    .line 42
    .line 43
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mTypeColumn:Ljava/lang/String;

    .line 44
    .line 45
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    invoke-interface {p2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    const/4 v3, -0x1

    .line 53
    if-ne v1, v3, :cond_37

    .line 54
    .line 55
    goto :goto_3b

    .line 56
    :cond_37
    invoke-interface {p2, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    :goto_3b
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mResources:Landroid/content/res/Resources;

    .line 61
    .line 62
    iget-object v3, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mLabelColumn:Ljava/lang/String;

    .line 63
    .line 64
    invoke-static {p2, v3}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->getColumnString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-virtual {p0, v1, v2, p2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->getTypeLabel(Landroid/content/res/Resources;ILjava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->addContactPointData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Ljava/lang/String;Ljava/util/Map;)V

    .line 73
    .line 74
    .line 75
    :cond_4a
    return-void
.end method

.method public final addNeededColumns(Ljava/util/Collection;)V
    .registers 5

    .line 1
    check-cast p1, Landroid/util/ArraySet;

    .line 2
    .line 3
    const-string v0, "_id"

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    const-string v0, "is_primary"

    .line 9
    .line 10
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    const-string v0, "is_super_primary"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    :goto_12
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mDataColumns:[Ljava/lang/String;

    .line 20
    .line 21
    array-length v2, v1

    .line 22
    if-ge v0, v2, :cond_1f

    .line 23
    .line 24
    aget-object v1, v1, v0

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    goto :goto_12

    .line 32
    :cond_1f
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mTypeColumn:Ljava/lang/String;

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;->mLabelColumn:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p1, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public abstract getTypeLabel(Landroid/content/res/Resources;ILjava/lang/String;)Ljava/lang/String;
.end method
