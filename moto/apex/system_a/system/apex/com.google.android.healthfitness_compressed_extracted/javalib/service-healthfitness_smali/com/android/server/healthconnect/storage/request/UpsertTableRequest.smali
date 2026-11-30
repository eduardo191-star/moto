.class public final Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mChildTableAndColumnPairsToDelete:Ljava/util/List;

.field public mChildTableRequests:Ljava/util/List;

.field public final mContentValues:Landroid/content/ContentValues;

.field public mParentCol:Ljava/lang/String;

.field public mPostUpsertCommands:Ljava/util/List;

.field public mRequiresUpdate:Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;

.field public mRowId:J

.field public final mTable:Ljava/lang/String;

.field public final mUniqueColumns:Ljava/util/List;

.field public mWhereClausesForUpdate:Lcom/android/server/healthconnect/storage/utils/WhereClauses;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/ContentValues;)V
    .registers 4

    .line 39
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 7
    .line 8
    const-wide/16 v1, -0x1

    .line 9
    .line 10
    iput-wide v1, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRowId:J

    .line 11
    .line 12
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$1;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRequiresUpdate:Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;

    .line 18
    .line 19
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 20
    .line 21
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableAndColumnPairsToDelete:Ljava/util/List;

    .line 22
    .line 23
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 33
    .line 34
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mContentValues:Landroid/content/ContentValues;

    .line 35
    .line 36
    iput-object p3, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 37
    .line 38
    return-void
.end method


# virtual methods
.method public final getContentValues()Landroid/content/ContentValues;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_17

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRowId:J

    .line 6
    .line 7
    const-wide/16 v2, -0x1

    .line 8
    .line 9
    cmp-long v2, v0, v2

    .line 10
    .line 11
    if-eqz v2, :cond_17

    .line 12
    .line 13
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mContentValues:Landroid/content/ContentValues;

    .line 14
    .line 15
    iget-object v3, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v2, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 22
    .line 23
    .line 24
    :cond_17
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mContentValues:Landroid/content/ContentValues;

    .line 25
    .line 26
    return-object p0
.end method

.method public final getReadWhereClauses()Lcom/android/server/healthconnect/storage/utils/WhereClauses;
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->OR:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_5c

    .line 19
    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Landroid/util/Pair;

    .line 25
    .line 26
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v3, Ljava/lang/Integer;

    .line 29
    .line 30
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eqz v3, :cond_4e

    .line 35
    .line 36
    const/4 v4, 0x1

    .line 37
    if-ne v3, v4, :cond_38

    .line 38
    .line 39
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v2, Ljava/lang/String;

    .line 42
    .line 43
    iget-object v3, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mContentValues:Landroid/content/ContentValues;

    .line 44
    .line 45
    invoke-virtual {v3, v2}, Landroid/content/ContentValues;->getAsByteArray(Ljava/lang/String;)[B

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-static {v3}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString([B)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    goto :goto_d

    .line 57
    :cond_38
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 58
    .line 59
    iget-object v0, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 60
    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    const-string v2, "Unable to find type: "

    .line 64
    .line 65
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    throw p0

    .line 79
    :cond_4e
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast v2, Ljava/lang/String;

    .line 82
    .line 83
    iget-object v3, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mContentValues:Landroid/content/ContentValues;

    .line 84
    .line 85
    invoke-virtual {v3, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    goto :goto_d

    .line 93
    :cond_5c
    return-object v0
.end method
