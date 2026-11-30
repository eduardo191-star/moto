.class public final Lcom/android/server/healthconnect/storage/request/CreateTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mChildTableRequests:Ljava/util/List;

.field public final mColumnInfo:Ljava/util/List;

.field public final mColumnsToIndex:Ljava/util/List;

.field public mForeignKeys:Ljava/util/List;

.field public mGeneratedColumnInfo:Ljava/util/List;

.field public final mTableName:Ljava/lang/String;

.field public final mUniqueColumns:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 17
    .line 18
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 24
    .line 25
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 26
    .line 27
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 28
    .line 29
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 30
    .line 31
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 32
    .line 33
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnInfo:Ljava/util/List;

    .line 34
    .line 35
    return-void
.end method

.method public static getCreateIndexCommand(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    const-string v1, "CREATE INDEX IF NOT EXISTS idx_"

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string v1, "_"

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v1, " ON "

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p0, "("

    .line 31
    .line 32
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string p0, ")"

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method


# virtual methods
.method public final addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 2
    .line 3
    if-nez v0, :cond_9

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    :cond_9
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 11
    .line 12
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->this$0:Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 18
    .line 19
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedTableName:Ljava/lang/String;

    .line 20
    .line 21
    iput-object p2, v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 22
    .line 23
    iput-object p3, v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedColumnNames:Ljava/util/List;

    .line 24
    .line 25
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 26
    .line 27
    .line 28
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_52

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_52

    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnInfo:Ljava/util/List;

    .line 23
    .line 24
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnInfo:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_52

    .line 31
    .line 32
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 33
    .line 34
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 35
    .line 36
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_52

    .line 41
    .line 42
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 43
    .line 44
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 45
    .line 46
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eqz v1, :cond_52

    .line 51
    .line 52
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 53
    .line 54
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 55
    .line 56
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-eqz v1, :cond_52

    .line 61
    .line 62
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 63
    .line 64
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 65
    .line 66
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    if-eqz v1, :cond_52

    .line 71
    .line 72
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 73
    .line 74
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 75
    .line 76
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    if-eqz p0, :cond_52

    .line 81
    .line 82
    return v0

    .line 83
    :cond_52
    return v2
.end method

.method public final hashCode()I
    .registers 7

    .line 1
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnInfo:Ljava/util/List;

    .line 2
    .line 3
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 4
    .line 5
    iget-object v3, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 6
    .line 7
    iget-object v4, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 8
    .line 9
    iget-object v5, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 10
    .line 11
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 12
    .line 13
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method
