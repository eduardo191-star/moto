.class public abstract synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;
    .registers 2

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    new-instance p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 18
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    return-object p0
.end method

.method public static m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .registers 3

    .line 14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/2addr v0, p1

    .line 15
    invoke-interface {p0, v0}, Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    move-result-object p0

    return-object p0
.end method

.method public static m(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method
