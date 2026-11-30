.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/SetSchemaResponseToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static toSetSchemaResponse(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Ljava/lang/String;)Landroid/app/appsearch/SetSchemaResponse;
    .registers 7

    .line 1
    new-instance v0, Landroid/app/appsearch/SetSchemaResponse$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SetSchemaResponse$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    :goto_7
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesCount()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    if-ge v2, v3, :cond_1f

    .line 13
    .line 14
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypes(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v0, v3}, Landroid/app/appsearch/SetSchemaResponse$Builder;->addDeletedType(Ljava/lang/String;)Landroid/app/appsearch/SetSchemaResponse$Builder;

    .line 27
    .line 28
    .line 29
    add-int/lit8 v2, v2, 0x1

    .line 30
    .line 31
    goto :goto_7

    .line 32
    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypesCount()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-ge v1, v2, :cond_37

    .line 37
    .line 38
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypes(I)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-virtual {v0, v2}, Landroid/app/appsearch/SetSchemaResponse$Builder;->addIncompatibleType(Ljava/lang/String;)Landroid/app/appsearch/SetSchemaResponse$Builder;

    .line 51
    .line 52
    .line 53
    add-int/lit8 v1, v1, 0x1

    .line 54
    .line 55
    goto :goto_1f

    .line 56
    :cond_37
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaResponse$Builder;->build()Landroid/app/appsearch/SetSchemaResponse;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    return-object p0
.end method
