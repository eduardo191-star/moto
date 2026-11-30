.class public final Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mColumnNames:Ljava/util/List;

.field public mReferencedColumnNames:Ljava/util/List;

.field public mReferencedTableName:Ljava/lang/String;

.field public synthetic this$0:Lcom/android/server/healthconnect/storage/request/CreateTableRequest;


# virtual methods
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
    instance-of v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_2a

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 13
    .line 14
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 15
    .line 16
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_2a

    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedTableName:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedTableName:Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_2a

    .line 31
    .line 32
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedColumnNames:Ljava/util/List;

    .line 33
    .line 34
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedColumnNames:Ljava/util/List;

    .line 35
    .line 36
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-eqz p0, :cond_2a

    .line 41
    .line 42
    return v0

    .line 43
    :cond_2a
    return v2
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedTableName:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedColumnNames:Ljava/util/List;

    .line 6
    .line 7
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method
