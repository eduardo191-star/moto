.class public final synthetic Lcom/android/server/healthconnect/storage/request/AlterTableRequest$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/storage/request/AlterTableRequest;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/AlterTableRequest$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->mTableName:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->getCreateIndexCommand(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
