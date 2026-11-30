.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p1, Ljava/lang/String;

    .line 2
    .line 3
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 4
    .line 5
    const-string v0, "parent_key"

    .line 6
    .line 7
    invoke-direct {p0, p1, v0}, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method
