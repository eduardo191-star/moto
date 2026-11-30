.class public final Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final columnName:Ljava/lang/String;

.field public final expression:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->columnName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->expression:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    .line 1
    if-ne p0, p1, :cond_3

    .line 2
    .line 3
    goto :goto_25

    .line 4
    :cond_3
    instance-of v0, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;

    .line 5
    .line 6
    if-eqz v0, :cond_27

    .line 7
    .line 8
    check-cast p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->columnName:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->columnName:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_27

    .line 19
    .line 20
    const-string v0, "INTEGER"

    .line 21
    .line 22
    invoke-virtual {v0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_27

    .line 27
    .line 28
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->expression:Ljava/lang/String;

    .line 29
    .line 30
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->expression:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_27

    .line 37
    .line 38
    :goto_25
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_27
    const/4 p0, 0x0

    .line 41
    return p0
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    const-string v0, "INTEGER"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->expression:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->columnName:Ljava/lang/String;

    .line 6
    .line 7
    filled-new-array {p0, v0, v1}, [Ljava/lang/Object;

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
