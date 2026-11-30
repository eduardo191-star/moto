.class public final synthetic Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    iget-object p0, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 4
    .line 5
    return-object p0
.end method
