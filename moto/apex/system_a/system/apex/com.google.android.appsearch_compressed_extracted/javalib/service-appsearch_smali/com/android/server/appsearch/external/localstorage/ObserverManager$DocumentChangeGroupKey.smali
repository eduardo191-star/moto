.class public final Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mDatabaseName:Ljava/lang/String;

.field public mNamespace:Ljava/lang/String;

.field public mPackageName:Ljava/lang/String;

.field public mSchemaName:Ljava/lang/String;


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
    instance-of v1, p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    return v2

    .line 11
    :cond_a
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mPackageName:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v3, p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mPackageName:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_35

    .line 22
    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mDatabaseName:Ljava/lang/String;

    .line 24
    .line 25
    iget-object v3, p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mDatabaseName:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_35

    .line 32
    .line 33
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mNamespace:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v3, p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mNamespace:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_35

    .line 42
    .line 43
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mSchemaName:Ljava/lang/String;

    .line 44
    .line 45
    iget-object p1, p1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mSchemaName:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    if-eqz p0, :cond_35

    .line 52
    .line 53
    return v0

    .line 54
    :cond_35
    return v2
.end method

.method public final hashCode()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mPackageName:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mDatabaseName:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mNamespace:Ljava/lang/String;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mSchemaName:Ljava/lang/String;

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method
