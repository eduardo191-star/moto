.class public abstract Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DATABASE_DELIMITER:C = '/'

.field public static final PACKAGE_DELIMITER:C = '$'


# direct methods
.method public static addPrefixToDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;Ljava/lang/String;)V
    .registers 9

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getSchema()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 24
    .line 25
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 26
    .line 27
    invoke-static {v1, v0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getNamespace()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 50
    .line 51
    .line 52
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 53
    .line 54
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 55
    .line 56
    invoke-static {v1, v0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const/4 v0, 0x0

    .line 60
    move v1, v0

    .line 61
    :goto_3c
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getPropertiesCount()I

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-ge v1, v2, :cond_90

    .line 66
    .line 67
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValuesCount()I

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    if-lez v2, :cond_8d

    .line 76
    .line 77
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;

    .line 86
    .line 87
    move v4, v0

    .line 88
    :goto_57
    if-ge v4, v2, :cond_7d

    .line 89
    .line 90
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast v5, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 93
    .line 94
    invoke-virtual {v5, v4}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValues(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 99
    .line 100
    .line 101
    move-result-object v5

    .line 102
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 103
    .line 104
    invoke-static {v5, p1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->addPrefixToDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 108
    .line 109
    .line 110
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 111
    .line 112
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 113
    .line 114
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 119
    .line 120
    invoke-static {v4, v5, v6}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$msetDocumentValues(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 121
    .line 122
    .line 123
    add-int/lit8 v4, v4, 0x1

    .line 124
    .line 125
    goto :goto_57

    .line 126
    :cond_7d
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 127
    .line 128
    .line 129
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 130
    .line 131
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 132
    .line 133
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 134
    .line 135
    .line 136
    move-result-object v3

    .line 137
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 138
    .line 139
    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetProperties(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 140
    .line 141
    .line 142
    :cond_8d
    add-int/lit8 v1, v1, 0x1

    .line 143
    .line 144
    goto :goto_3c

    .line 145
    :cond_90
    return-void
.end method

.method public static createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const/16 p0, 0x24

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const/16 p0, 0x2f

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public static getDatabaseName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1
    const/16 v0, 0x24

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const-string v1, ""

    .line 8
    .line 9
    const-string v2, "AppSearchPrefixUtil"

    .line 10
    .line 11
    const/4 v3, -0x1

    .line 12
    if-ne v0, v3, :cond_17

    .line 13
    .line 14
    const-string v0, "Malformed prefix doesn\'t contain package delimiter: "

    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    return-object v1

    .line 24
    :cond_17
    add-int/lit8 v0, v0, 0x1

    .line 25
    .line 26
    const/16 v4, 0x2f

    .line 27
    .line 28
    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->indexOf(II)I

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-ne v4, v3, :cond_2b

    .line 33
    .line 34
    const-string v0, "Malformed prefix doesn\'t contain database delimiter: "

    .line 35
    .line 36
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    return-object v1

    .line 44
    :cond_2b
    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0
.end method

.method public static getPackageName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    const/16 v0, 0x24

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, -0x1

    .line 8
    if-ne v0, v1, :cond_17

    .line 9
    .line 10
    const-string v0, "Malformed prefix doesn\'t contain package delimiter: "

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v0, "AppSearchPrefixUtil"

    .line 17
    .line 18
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    const-string p0, ""

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    const/4 v1, 0x0

    .line 25
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0
.end method

.method public static getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    const/16 v0, 0x2f

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, -0x1

    .line 8
    if-eq v0, v1, :cond_11

    .line 9
    .line 10
    add-int/lit8 v0, v0, 0x1

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_11
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 19
    .line 20
    new-instance v1, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v2, "The prefixed value \""

    .line 23
    .line 24
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p0, "\" doesn\'t contain a valid database name"

    .line 31
    .line 32
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const/4 v1, 0x2

    .line 40
    invoke-direct {v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw v0
.end method

.method public static removePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    const/16 v0, 0x2f

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, -0x1

    .line 8
    if-eq v0, v1, :cond_10

    .line 9
    .line 10
    add-int/lit8 v0, v0, 0x1

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :cond_10
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 18
    .line 19
    new-instance v1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v2, "The prefixed value \""

    .line 22
    .line 23
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string p0, "\" doesn\'t contain a valid database name"

    .line 30
    .line 31
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    const/4 v1, 0x2

    .line 39
    invoke-direct {v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw v0
.end method

.method public static removePrefixesFromDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;)Ljava/lang/String;
    .registers 13

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getSchema()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getNamespace()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const-string v3, ", "

    .line 22
    .line 23
    const-string v4, "Found unexpected multiple prefix names in document: "

    .line 24
    .line 25
    const/4 v5, 0x2

    .line 26
    if-eqz v2, :cond_b5

    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getSchema()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 37
    .line 38
    .line 39
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 42
    .line 43
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getNamespace()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 55
    .line 56
    .line 57
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 58
    .line 59
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 60
    .line 61
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    const/4 v1, 0x0

    .line 65
    move v2, v1

    .line 66
    :goto_41
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getPropertiesCount()I

    .line 67
    .line 68
    .line 69
    move-result v6

    .line 70
    if-ge v2, v6, :cond_b4

    .line 71
    .line 72
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValuesCount()I

    .line 77
    .line 78
    .line 79
    move-result v6

    .line 80
    if-lez v6, :cond_b1

    .line 81
    .line 82
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 83
    .line 84
    .line 85
    move-result-object v7

    .line 86
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 87
    .line 88
    .line 89
    move-result-object v7

    .line 90
    check-cast v7, Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;

    .line 91
    .line 92
    move v8, v1

    .line 93
    :goto_5c
    if-ge v8, v6, :cond_a1

    .line 94
    .line 95
    iget-object v9, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 96
    .line 97
    check-cast v9, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 98
    .line 99
    invoke-virtual {v9, v8}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValues(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 100
    .line 101
    .line 102
    move-result-object v9

    .line 103
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 104
    .line 105
    .line 106
    move-result-object v9

    .line 107
    check-cast v9, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 108
    .line 109
    invoke-static {v9}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v10

    .line 113
    invoke-virtual {v10, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v11

    .line 117
    if-eqz v11, :cond_89

    .line 118
    .line 119
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 120
    .line 121
    .line 122
    iget-object v10, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 123
    .line 124
    check-cast v10, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 125
    .line 126
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    check-cast v9, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 131
    .line 132
    invoke-static {v8, v9, v10}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$msetDocumentValues(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 133
    .line 134
    .line 135
    add-int/lit8 v8, v8, 0x1

    .line 136
    .line 137
    goto :goto_5c

    .line 138
    :cond_89
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 139
    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-direct {p0, v5, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 159
    .line 160
    .line 161
    throw p0

    .line 162
    :cond_a1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 163
    .line 164
    .line 165
    iget-object v6, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 166
    .line 167
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 168
    .line 169
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 170
    .line 171
    .line 172
    move-result-object v7

    .line 173
    check-cast v7, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 174
    .line 175
    invoke-static {v2, v6, v7}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetProperties(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 176
    .line 177
    .line 178
    :cond_b1
    add-int/lit8 v2, v2, 0x1

    .line 179
    .line 180
    goto :goto_41

    .line 181
    :cond_b4
    return-object v0

    .line 182
    :cond_b5
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 183
    .line 184
    new-instance v2, Ljava/lang/StringBuilder;

    .line 185
    .line 186
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    invoke-direct {p0, v5, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 203
    .line 204
    .line 205
    throw p0
.end method

.method public static removePrefixesFromSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;->getSchemaType()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;->getSchemaType()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 22
    .line 23
    .line 24
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 25
    .line 26
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 27
    .line 28
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const/4 v1, 0x0

    .line 32
    move v2, v1

    .line 33
    :goto_20
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 36
    .line 37
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getPropertiesCount()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-ge v2, v3, :cond_77

    .line 42
    .line 43
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 44
    .line 45
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 46
    .line 47
    invoke-virtual {v3, v2}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-nez v3, :cond_74

    .line 60
    .line 61
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 62
    .line 63
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 64
    .line 65
    invoke-virtual {v3, v2}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 74
    .line 75
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 76
    .line 77
    check-cast v4, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 78
    .line 79
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 92
    .line 93
    .line 94
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    check-cast v5, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 97
    .line 98
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 102
    .line 103
    .line 104
    iget-object v4, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 105
    .line 106
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 107
    .line 108
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 113
    .line 114
    invoke-static {v4, v2, v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetProperties(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;ILcom/android/server/appsearch/icing/proto/PropertyConfigProto;)V

    .line 115
    .line 116
    .line 117
    :cond_74
    add-int/lit8 v2, v2, 0x1

    .line 118
    .line 119
    goto :goto_20

    .line 120
    :cond_77
    :goto_77
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 121
    .line 122
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 123
    .line 124
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    if-ge v1, v2, :cond_9e

    .line 129
    .line 130
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 131
    .line 132
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 133
    .line 134
    invoke-virtual {v2, v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypes(I)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 147
    .line 148
    .line 149
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 150
    .line 151
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 152
    .line 153
    invoke-static {v3, v1, v2}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetParentTypes(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;ILjava/lang/String;)V

    .line 154
    .line 155
    .line 156
    add-int/lit8 v1, v1, 0x1

    .line 157
    .line 158
    goto :goto_77

    .line 159
    :cond_9e
    return-void
.end method
