.class public final Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAllAllowedPrefixes:Ljava/util/Set;

.field public final mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

.field public final mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public final mNamespaceCache:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

.field public final mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

.field public final mQueryExpression:Ljava/lang/String;

.field public final mSchemaCache:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

.field public final mSearchSpec:Landroid/app/appsearch/SearchSpec;

.field public final mTargetPrefixedNamespaceFilters:Ljava/util/Set;

.field public final mTargetPrefixedSchemaFilters:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V
    .registers 14

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 6
    .line 7
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mQueryExpression:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-object p1, p2

    .line 16
    check-cast p1, Landroid/app/appsearch/SearchSpec;

    .line 17
    .line 18
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 19
    .line 20
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    check-cast p3, Ljava/util/Set;

    .line 24
    .line 25
    iput-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mAllAllowedPrefixes:Ljava/util/Set;

    .line 26
    .line 27
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    iput-object p4, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNamespaceCache:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 31
    .line 32
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    iput-object p5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSchemaCache:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 36
    .line 37
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    check-cast p6, Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 41
    .line 42
    iput-object p6, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 43
    .line 44
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 49
    .line 50
    .line 51
    move-result p6

    .line 52
    if-eqz p6, :cond_38

    .line 53
    .line 54
    iput-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 55
    .line 56
    goto :goto_5f

    .line 57
    :cond_38
    new-instance p6, Landroid/util/ArraySet;

    .line 58
    .line 59
    invoke-direct {p6}, Landroid/util/ArraySet;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object p6, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 63
    .line 64
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    :cond_43
    :goto_43
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 69
    .line 70
    .line 71
    move-result p6

    .line 72
    if-eqz p6, :cond_5f

    .line 73
    .line 74
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p6

    .line 78
    check-cast p6, Ljava/lang/String;

    .line 79
    .line 80
    invoke-static {p6}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    if-eqz v0, :cond_43

    .line 89
    .line 90
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 91
    .line 92
    invoke-interface {v0, p6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    goto :goto_43

    .line 96
    :cond_5f
    :goto_5f
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 97
    .line 98
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec;->getFilterNamespaces()Ljava/util/List;

    .line 99
    .line 100
    .line 101
    move-result-object p3

    .line 102
    invoke-static {p1, p4, p3}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverterUtil;->generateTargetNamespaceFilters(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Ljava/util/List;)Ljava/util/Set;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 107
    .line 108
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    if-nez p1, :cond_7e

    .line 113
    .line 114
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 115
    .line 116
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec;->getFilterSchemas()Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object p3

    .line 120
    invoke-static {p1, p5, p3}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverterUtil;->generateTargetSchemaFilters(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Ljava/util/List;)Ljava/util/Set;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 125
    .line 126
    goto :goto_85

    .line 127
    :cond_7e
    new-instance p1, Landroid/util/ArraySet;

    .line 128
    .line 129
    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 130
    .line 131
    .line 132
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 133
    .line 134
    :goto_85
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    if-nez p1, :cond_8c

    .line 139
    .line 140
    return-void

    .line 141
    :cond_8c
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 142
    .line 143
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getNestedQuery()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mAllAllowedPrefixes:Ljava/util/Set;

    .line 152
    .line 153
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 154
    .line 155
    move-object v4, p4

    .line 156
    move-object v5, p5

    .line 157
    invoke-direct/range {v0 .. v6}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 158
    .line 159
    .line 160
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 161
    .line 162
    return-void
.end method

.method public static getNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;
    .registers 7

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_63

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    iget-object v2, p1, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 23
    .line 24
    check-cast v2, Landroid/util/ArrayMap;

    .line 25
    .line 26
    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    check-cast v1, Ljava/util/Set;

    .line 31
    .line 32
    if-nez v1, :cond_22

    .line 33
    .line 34
    goto :goto_9

    .line 35
    :cond_22
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-eqz v2, :cond_9

    .line 44
    .line 45
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Ljava/lang/String;

    .line 50
    .line 51
    :try_start_32
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3
    :try_end_36
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_32 .. :try_end_36} :catch_4a

    .line 55
    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    check-cast v4, Ljava/util/List;

    .line 60
    .line 61
    if-nez v4, :cond_46

    .line 62
    .line 63
    new-instance v4, Ljava/util/ArrayList;

    .line 64
    .line 65
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    :cond_46
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    goto :goto_26

    .line 75
    :catch_4a
    new-instance v3, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v4, "Prefixed namespace "

    .line 78
    .line 79
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    const-string v2, " is malformed."

    .line 86
    .line 87
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    const-string v3, "AppSearchSearchSpecConv"

    .line 95
    .line 96
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    goto :goto_26

    .line 100
    :cond_63
    return-object v0
.end method

.method public static getPackageAndNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;
    .registers 8

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_71

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    iget-object v2, p1, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 23
    .line 24
    check-cast v2, Landroid/util/ArrayMap;

    .line 25
    .line 26
    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    check-cast v2, Ljava/util/Set;

    .line 31
    .line 32
    if-nez v2, :cond_22

    .line 33
    .line 34
    goto :goto_9

    .line 35
    :cond_22
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    const-string v3, ""

    .line 40
    .line 41
    invoke-static {v1, v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    :goto_30
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_9

    .line 54
    .line 55
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    check-cast v3, Ljava/lang/String;

    .line 60
    .line 61
    :try_start_3c
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4
    :try_end_40
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3c .. :try_end_40} :catch_58

    .line 65
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    check-cast v5, Ljava/util/List;

    .line 74
    .line 75
    if-nez v5, :cond_54

    .line 76
    .line 77
    new-instance v5, Ljava/util/ArrayList;

    .line 78
    .line 79
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    :cond_54
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    goto :goto_30

    .line 89
    :catch_58
    new-instance v4, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    const-string v5, "Prefixed namespace "

    .line 92
    .line 93
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string v3, " is malformed."

    .line 100
    .line 101
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v3

    .line 108
    const-string v4, "AppSearchSearchSpecConv"

    .line 109
    .line 110
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    .line 112
    .line 113
    goto :goto_30

    .line 114
    :cond_71
    return-object v0
.end method

.method public static getPackageAndSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;
    .registers 8

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_6c

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v1}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    const-string v3, ""

    .line 31
    .line 32
    invoke-static {v1, v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-eqz v3, :cond_9

    .line 49
    .line 50
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    check-cast v3, Ljava/lang/String;

    .line 55
    .line 56
    :try_start_37
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v4
    :try_end_3b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_37 .. :try_end_3b} :catch_53

    .line 60
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    check-cast v5, Ljava/util/List;

    .line 69
    .line 70
    if-nez v5, :cond_4f

    .line 71
    .line 72
    new-instance v5, Ljava/util/ArrayList;

    .line 73
    .line 74
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    :cond_4f
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    goto :goto_2b

    .line 84
    :catch_53
    new-instance v4, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    const-string v5, "Prefixed schema "

    .line 87
    .line 88
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string v3, " is malformed."

    .line 95
    .line 96
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    const-string v4, "AppSearchSearchSpecConv"

    .line 104
    .line 105
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    goto :goto_2b

    .line 109
    :cond_6c
    return-object v0
.end method

.method public static getSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;
    .registers 7

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_5e

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, v1}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz v2, :cond_9

    .line 39
    .line 40
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Ljava/lang/String;

    .line 45
    .line 46
    :try_start_2d
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v3
    :try_end_31
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2d .. :try_end_31} :catch_45

    .line 50
    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    check-cast v4, Ljava/util/List;

    .line 55
    .line 56
    if-nez v4, :cond_41

    .line 57
    .line 58
    new-instance v4, Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    :cond_41
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    goto :goto_21

    .line 70
    :catch_45
    new-instance v3, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v4, "Prefixed schema "

    .line 73
    .line 74
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v2, " is malformed."

    .line 81
    .line 82
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    const-string v3, "AppSearchSearchSpecConv"

    .line 90
    .line 91
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    goto :goto_21

    .line 95
    :cond_5e
    return-object v0
.end method


# virtual methods
.method public final hasNothingToSearch()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 2
    .line 3
    check-cast v0, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_17

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 12
    .line 13
    check-cast p0, Landroid/util/ArraySet;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_15

    .line 20
    .line 21
    goto :goto_17

    .line 22
    :cond_15
    const/4 p0, 0x0

    .line 23
    return p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x1

    .line 25
    return p0
.end method

.method public final removeInaccessibleSchemaFilterCached(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Ljava/util/Set;Ljava/util/Set;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 2
    .line 3
    check-cast v0, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_40

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Ljava/lang/String;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    move-object v3, p4

    .line 26
    check-cast v3, Landroid/util/ArraySet;

    .line 27
    .line 28
    invoke-virtual {v3, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-eqz v4, :cond_22

    .line 33
    .line 34
    goto :goto_8

    .line 35
    :cond_22
    move-object v4, p3

    .line 36
    check-cast v4, Landroid/util/ArraySet;

    .line 37
    .line 38
    invoke-virtual {v4, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    if-eqz v5, :cond_2f

    .line 43
    .line 44
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 45
    .line 46
    .line 47
    goto :goto_8

    .line 48
    :cond_2f
    invoke-static {p1, v2, v1, p2, p5}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    if-nez v2, :cond_3c

    .line 53
    .line 54
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v4, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    goto :goto_8

    .line 61
    :cond_3c
    invoke-virtual {v3, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    goto :goto_8

    .line 65
    :cond_40
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 66
    .line 67
    if-eqz p0, :cond_47

    .line 68
    .line 69
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->removeInaccessibleSchemaFilterCached(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Ljava/util/Set;Ljava/util/Set;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V

    .line 70
    .line 71
    .line 72
    :cond_47
    return-void
.end method

.method public final toResultSpecProto(Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Z)Lcom/android/server/appsearch/icing/proto/ResultSpecProto;
    .registers 16

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 2
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getResultCountPerPage()I

    move-result v1

    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v2, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumPerPage(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 6
    invoke-virtual {v2}, Landroid/app/appsearch/SearchSpec;->getSnippetCount()I

    move-result v2

    .line 7
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->-$$Nest$msetNumToSnippet(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;I)V

    .line 9
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 10
    invoke-virtual {v2}, Landroid/app/appsearch/SearchSpec;->getSnippetCountPerProperty()I

    move-result v2

    .line 11
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->-$$Nest$msetNumMatchesPerProperty(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;I)V

    .line 13
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 14
    invoke-virtual {v2}, Landroid/app/appsearch/SearchSpec;->getMaxSnippetSize()I

    move-result v2

    .line 15
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 16
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->-$$Nest$msetMaxWindowUtf32Length(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;I)V

    .line 17
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 18
    invoke-virtual {v2}, Landroid/app/appsearch/SearchSpec;->shouldRetrieveEmbeddingMatchInfos()Z

    move-result v2

    .line 19
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 20
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->-$$Nest$msetGetEmbeddingMatchInfo(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;Z)V

    .line 21
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 22
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v2, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetSnippetSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;)V

    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    if-eqz p3, :cond_8d

    .line 24
    check-cast v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 25
    iget-object p3, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 26
    monitor-enter p3

    .line 27
    :try_start_71
    invoke-virtual {v1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 28
    iget-object v1, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    const-string v2, "icing_max_page_bytes_limit"

    const/high16 v3, 0x80000

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit p3
    :try_end_7f
    .catchall {:try_start_71 .. :try_end_7f} :catchall_8a

    .line 29
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 30
    iget-object p3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast p3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {p3, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumTotalBytesPerPageThreshold(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    goto :goto_ab

    :catchall_8a
    move-exception p0

    .line 31
    :try_start_8b
    monitor-exit p3
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8a

    throw p0

    .line 32
    :cond_8d
    check-cast v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 33
    iget-object p3, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 34
    monitor-enter p3

    .line 35
    :try_start_92
    invoke-virtual {v1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 36
    iget-object v1, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    const-string v2, "icing_max_page_bytes_limit"

    const v3, 0x7fffffff

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    monitor-exit p3
    :try_end_a1
    .catchall {:try_start_92 .. :try_end_a1} :catchall_517

    .line 37
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 38
    iget-object p3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast p3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {p3, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumTotalBytesPerPageThreshold(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 39
    :goto_ab
    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    move-result-object p3

    if-eqz p3, :cond_c1

    .line 40
    invoke-virtual {p3}, Landroid/app/appsearch/JoinSpec;->getMaxJoinedResultCount()I

    move-result p3

    .line 41
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 42
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {v1, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetMaxJoinedChildrenPerParentToReturn(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 43
    :cond_c1
    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingTypeFlags()I

    move-result p3

    .line 44
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NONE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    const/4 v2, 0x0

    packed-switch p3, :pswitch_data_51a

    goto/16 :goto_47e

    .line 45
    :pswitch_cf
    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 46
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result v1

    .line 47
    invoke-static {p3, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getPackageAndNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;

    move-result-object p1

    .line 48
    invoke-static {p3, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getPackageAndSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;

    move-result-object p2

    .line 49
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_183

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 50
    move-object v3, p2

    check-cast v3, Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_100
    :goto_100
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 51
    new-instance v5, Ljava/util/ArrayList;

    .line 52
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v7, v6

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v2

    .line 53
    :goto_11b
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_16e

    .line 54
    invoke-interface {p3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move v8, v2

    .line 55
    :goto_12c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_16b

    .line 56
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 57
    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_168

    .line 58
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v9

    .line 59
    invoke-interface {p3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;->setNamespace$3(Ljava/lang/String;)V

    .line 60
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 61
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 62
    iget-object v11, v9, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v11, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    invoke-static {v11, v10}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v9

    check-cast v9, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 64
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_168
    add-int/lit8 v8, v8, 0x1

    goto :goto_12c

    :cond_16b
    add-int/lit8 v6, v6, 0x1

    goto :goto_11b

    .line 65
    :cond_16e
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_100

    .line 66
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object v4

    .line 67
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 68
    invoke-virtual {v4, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 69
    invoke-virtual {v0, v4}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto/16 :goto_100

    .line 70
    :cond_183
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NAMESPACE_AND_SCHEMA_TYPE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 71
    :pswitch_187
    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 72
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result v1

    .line 73
    invoke-static {p3, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;

    move-result-object p1

    .line 74
    invoke-static {p3, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;

    move-result-object p2

    .line 75
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_268

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 76
    move-object v3, p2

    check-cast v3, Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1b8
    :goto_1b8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 77
    new-instance v5, Ljava/util/ArrayList;

    .line 78
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    mul-int/2addr v7, v6

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v2

    .line 79
    :goto_1d3
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_253

    move v7, v2

    .line 80
    :goto_1da
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_250

    .line 81
    :try_start_1e0
    invoke-interface {p3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 82
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_24d

    .line 83
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v8

    .line 84
    invoke-interface {p3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;->setNamespace$3(Ljava/lang/String;)V

    .line 85
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 86
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 87
    iget-object v10, v8, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v10, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    invoke-static {v10, v9}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v8

    check-cast v8, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 89
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_220
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1e0 .. :try_end_220} :catch_221

    goto :goto_24d

    .line 90
    :catch_221
    const-string v8, "AppSearchSearchSpecConv"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Prefixed string "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-interface {p3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " or "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " is malformed."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 93
    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24d
    :goto_24d
    add-int/lit8 v7, v7, 0x1

    goto :goto_1da

    :cond_250
    add-int/lit8 v6, v6, 0x1

    goto :goto_1d3

    .line 94
    :cond_253
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1b8

    .line 95
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object v4

    .line 96
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 97
    invoke-virtual {v4, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 98
    invoke-virtual {v0, v4}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto/16 :goto_1b8

    .line 99
    :cond_268
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NAMESPACE_AND_SCHEMA_TYPE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 100
    :pswitch_26c
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 101
    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result p3

    .line 102
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getPackageAndSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;

    move-result-object p1

    .line 103
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_282
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2cc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    .line 105
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    .line 106
    :goto_298
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2be

    .line 107
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v4

    .line 108
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 109
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 110
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v6, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;Ljava/lang/String;)V

    .line 111
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 112
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_298

    .line 113
    :cond_2be
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object p2

    .line 114
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 115
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 116
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto :goto_282

    .line 117
    :cond_2cc
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->SCHEMA_TYPE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 118
    :pswitch_2d0
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 119
    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result p3

    .line 120
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getSchemaToPrefixedSchemas(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)Ljava/util/Map;

    move-result-object p1

    .line 121
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_330

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 122
    new-instance v1, Ljava/util/ArrayList;

    .line 123
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    .line 124
    :goto_2fc
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_322

    .line 125
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v4

    .line 126
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 127
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 128
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v6, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 130
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2fc

    .line 131
    :cond_322
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object p2

    .line 132
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 133
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 134
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto :goto_2e6

    .line 135
    :cond_330
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->SCHEMA_TYPE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 136
    :pswitch_334
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 137
    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result p3

    .line 138
    invoke-static {p2, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getPackageAndNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;

    move-result-object p1

    .line 139
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_34a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_38d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 140
    new-instance v1, Ljava/util/ArrayList;

    .line 141
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    .line 142
    :goto_360
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_37f

    .line 143
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v4

    .line 144
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;->setNamespace$3(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 146
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_360

    .line 147
    :cond_37f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object p2

    .line 148
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 149
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 150
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto :goto_34a

    .line 151
    :cond_38d
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NAMESPACE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 152
    :pswitch_391
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 153
    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result p3

    .line 154
    invoke-static {p2, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->getNamespaceToPrefixedNamespaces(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;)Ljava/util/Map;

    move-result-object p1

    .line 155
    check-cast p1, Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3a7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3ea

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 156
    new-instance v1, Ljava/util/ArrayList;

    .line 157
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    .line 158
    :goto_3bd
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3dc

    .line 159
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v4

    .line 160
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;->setNamespace$3(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 162
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3bd

    .line 163
    :cond_3dc
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object p2

    .line 164
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 165
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 166
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto :goto_3a7

    .line 167
    :cond_3ea
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NAMESPACE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    goto/16 :goto_47e

    .line 168
    :pswitch_3ee
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    iget-object p3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 169
    invoke-virtual {p3}, Landroid/app/appsearch/SearchSpec;->getResultGroupingLimit()I

    move-result p3

    .line 170
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 171
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3ff
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_430

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 172
    iget-object v4, p1, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 173
    check-cast v4, Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    if-nez v4, :cond_418

    goto :goto_3ff

    .line 174
    :cond_418
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 175
    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    if-nez v5, :cond_42c

    .line 176
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 177
    invoke-virtual {v1, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    :cond_42c
    invoke-interface {v5, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_3ff

    .line 179
    :cond_430
    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_438
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_47c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 180
    new-instance v1, Ljava/util/ArrayList;

    .line 181
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 182
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_451
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 183
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;

    move-result-object v4

    .line 184
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry$Builder;->setNamespace$3(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Entry;

    .line 186
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_451

    .line 187
    :cond_46e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;

    move-result-object p2

    .line 188
    invoke-virtual {p2, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->addAllEntryGroupings(Ljava/lang/Iterable;)V

    .line 189
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;->setMaxResults$1(I)V

    .line 190
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;->addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V

    goto :goto_438

    .line 191
    :cond_47c
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NAMESPACE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    .line 192
    :goto_47e
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 193
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast p1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {p1, v1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetResultGroupType(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;)V

    .line 194
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 195
    invoke-virtual {p1}, Landroid/app/appsearch/SearchSpec;->getProjections()Ljava/util/Map;

    move-result-object p1

    .line 196
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/converter/TypePropertyPathToProtoConverter;->toTypePropertyMaskBuilderList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    .line 197
    :goto_492
    move-object p2, p1

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge v2, p3, :cond_510

    .line 198
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 199
    iget-object p3, p3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 200
    check-cast p3, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->getSchemaType()Ljava/lang/String;

    move-result-object p3

    .line 201
    const-string v1, "*"

    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c8

    .line 202
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 203
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 204
    iget-object p3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast p3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {p3, p2}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$maddTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    goto :goto_50d

    .line 205
    :cond_4c8
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4ce
    :goto_4ce
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_50d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 206
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 207
    iget-object v4, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    check-cast v4, Landroid/util/ArraySet;

    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4ce

    .line 208
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 209
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 210
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 211
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 212
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {v4, v3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$maddTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    goto :goto_4ce

    :cond_50d
    :goto_50d
    add-int/lit8 v2, v2, 0x1

    goto :goto_492

    .line 213
    :cond_510
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    return-object p0

    :catchall_517
    move-exception p0

    .line 214
    :try_start_518
    monitor-exit p3
    :try_end_519
    .catchall {:try_start_518 .. :try_end_519} :catchall_517

    throw p0

    :pswitch_data_51a
    .packed-switch 0x1
        :pswitch_3ee
        :pswitch_391
        :pswitch_334
        :pswitch_2d0
        :pswitch_26c
        :pswitch_187
        :pswitch_cf
    .end packed-switch
.end method

.method public final toScoringSpecProto()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;
    .registers 11

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 6
    .line 7
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getOrder()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    if-eqz v2, :cond_1e3

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 18
    .line 19
    .line 20
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 23
    .line 24
    invoke-static {v1, v2}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$msetOrderBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;)V

    .line 25
    .line 26
    .line 27
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 28
    .line 29
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getRankingStrategy()I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    packed-switch v1, :pswitch_data_1f0

    .line 34
    .line 35
    .line 36
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 37
    .line 38
    const-string v0, "Invalid result ranking strategy: "

    .line 39
    .line 40
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :pswitch_2f
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->ADVANCED_SCORING_EXPRESSION:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 49
    .line 50
    goto :goto_4c

    .line 51
    :pswitch_32
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->JOIN_AGGREGATE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 52
    .line 53
    goto :goto_4c

    .line 54
    :pswitch_35
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 55
    .line 56
    goto :goto_4c

    .line 57
    :pswitch_38
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 58
    .line 59
    goto :goto_4c

    .line 60
    :pswitch_3b
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 61
    .line 62
    goto :goto_4c

    .line 63
    :pswitch_3e
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 64
    .line 65
    goto :goto_4c

    .line 66
    :pswitch_41
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->RELEVANCE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 67
    .line 68
    goto :goto_4c

    .line 69
    :pswitch_44
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->CREATION_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 70
    .line 71
    goto :goto_4c

    .line 72
    :pswitch_47
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->DOCUMENT_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 73
    .line 74
    goto :goto_4c

    .line 75
    :pswitch_4a
    sget-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 76
    .line 77
    :goto_4c
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 78
    .line 79
    .line 80
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 81
    .line 82
    check-cast v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 83
    .line 84
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$msetRankBy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;)V

    .line 85
    .line 86
    .line 87
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 88
    .line 89
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getPropertyWeights()Ljava/util/Map;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    :cond_67
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 105
    .line 106
    .line 107
    move-result v2

    .line 108
    if-eqz v2, :cond_117

    .line 109
    .line 110
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    check-cast v2, Ljava/util/Map$Entry;

    .line 115
    .line 116
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 117
    .line 118
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    :cond_79
    :goto_79
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    if-eqz v4, :cond_67

    .line 127
    .line 128
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    check-cast v4, Ljava/lang/String;

    .line 133
    .line 134
    new-instance v5, Ljava/lang/StringBuilder;

    .line 135
    .line 136
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v4

    .line 146
    check-cast v4, Ljava/lang/String;

    .line 147
    .line 148
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 156
    .line 157
    check-cast v5, Landroid/util/ArraySet;

    .line 158
    .line 159
    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v5

    .line 163
    if-eqz v5, :cond_79

    .line 164
    .line 165
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;->newBuilder()Lcom/android/server/appsearch/icing/proto/TypePropertyWeights$Builder;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 170
    .line 171
    .line 172
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 173
    .line 174
    check-cast v6, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;

    .line 175
    .line 176
    invoke-static {v6, v4}, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v4

    .line 183
    check-cast v4, Ljava/util/Map;

    .line 184
    .line 185
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 186
    .line 187
    .line 188
    move-result-object v4

    .line 189
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 190
    .line 191
    .line 192
    move-result-object v4

    .line 193
    :goto_c0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 194
    .line 195
    .line 196
    move-result v6

    .line 197
    if-eqz v6, :cond_105

    .line 198
    .line 199
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v6

    .line 203
    check-cast v6, Ljava/util/Map$Entry;

    .line 204
    .line 205
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PropertyWeight;->newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyWeight$Builder;

    .line 206
    .line 207
    .line 208
    move-result-object v7

    .line 209
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v8

    .line 213
    check-cast v8, Ljava/lang/String;

    .line 214
    .line 215
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 216
    .line 217
    .line 218
    iget-object v9, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 219
    .line 220
    check-cast v9, Lcom/android/server/appsearch/icing/proto/PropertyWeight;

    .line 221
    .line 222
    invoke-static {v9, v8}, Lcom/android/server/appsearch/icing/proto/PropertyWeight;->-$$Nest$msetPath(Lcom/android/server/appsearch/icing/proto/PropertyWeight;Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    check-cast v6, Ljava/lang/Double;

    .line 230
    .line 231
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    .line 232
    .line 233
    .line 234
    move-result-wide v8

    .line 235
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 236
    .line 237
    .line 238
    iget-object v6, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 239
    .line 240
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyWeight;

    .line 241
    .line 242
    invoke-static {v6, v8, v9}, Lcom/android/server/appsearch/icing/proto/PropertyWeight;->-$$Nest$msetWeight(Lcom/android/server/appsearch/icing/proto/PropertyWeight;D)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 246
    .line 247
    .line 248
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 249
    .line 250
    check-cast v6, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;

    .line 251
    .line 252
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 253
    .line 254
    .line 255
    move-result-object v7

    .line 256
    check-cast v7, Lcom/android/server/appsearch/icing/proto/PropertyWeight;

    .line 257
    .line 258
    invoke-static {v6, v7}, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;->-$$Nest$maddPropertyWeights(Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;Lcom/android/server/appsearch/icing/proto/PropertyWeight;)V

    .line 259
    .line 260
    .line 261
    goto :goto_c0

    .line 262
    :cond_105
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 263
    .line 264
    .line 265
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 266
    .line 267
    check-cast v4, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 268
    .line 269
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 270
    .line 271
    .line 272
    move-result-object v5

    .line 273
    check-cast v5, Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;

    .line 274
    .line 275
    invoke-static {v4, v5}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$maddTypePropertyWeights(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyWeights;)V

    .line 276
    .line 277
    .line 278
    goto/16 :goto_79

    .line 279
    .line 280
    :cond_117
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 281
    .line 282
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getAdvancedRankingExpression()Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 287
    .line 288
    .line 289
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 290
    .line 291
    check-cast v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 292
    .line 293
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$msetAdvancedScoringExpression(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 297
    .line 298
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getInformationalRankingExpressions()Ljava/util/List;

    .line 299
    .line 300
    .line 301
    move-result-object v1

    .line 302
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 303
    .line 304
    .line 305
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 306
    .line 307
    check-cast v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 308
    .line 309
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$maddAllAdditionalAdvancedScoringExpressions(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Ljava/lang/Iterable;)V

    .line 310
    .line 311
    .line 312
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 313
    .line 314
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->isScorablePropertyRankingEnabled()Z

    .line 315
    .line 316
    .line 317
    move-result v1

    .line 318
    if-eqz v1, :cond_1dc

    .line 319
    .line 320
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 321
    .line 322
    .line 323
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 324
    .line 325
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 326
    .line 327
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$maddScoringFeatureTypesEnabled(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V

    .line 328
    .line 329
    .line 330
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 331
    .line 332
    new-instance v1, Landroid/util/ArrayMap;

    .line 333
    .line 334
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 335
    .line 336
    .line 337
    check-cast p0, Landroid/util/ArraySet;

    .line 338
    .line 339
    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 340
    .line 341
    .line 342
    move-result-object p0

    .line 343
    :goto_156
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 344
    .line 345
    .line 346
    move-result v2

    .line 347
    if-eqz v2, :cond_193

    .line 348
    .line 349
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    check-cast v2, Ljava/lang/String;

    .line 354
    .line 355
    :try_start_162
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 356
    .line 357
    .line 358
    move-result-object v3
    :try_end_166
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_162 .. :try_end_166} :catch_17a

    .line 359
    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    move-result-object v4

    .line 363
    check-cast v4, Ljava/util/Set;

    .line 364
    .line 365
    if-nez v4, :cond_176

    .line 366
    .line 367
    new-instance v4, Landroid/util/ArraySet;

    .line 368
    .line 369
    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v1, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    .line 374
    .line 375
    :cond_176
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 376
    .line 377
    .line 378
    goto :goto_156

    .line 379
    :catch_17a
    new-instance v3, Ljava/lang/StringBuilder;

    .line 380
    .line 381
    const-string v4, "Prefixed schema "

    .line 382
    .line 383
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 384
    .line 385
    .line 386
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    const-string v2, " is malformed."

    .line 390
    .line 391
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v2

    .line 398
    const-string v3, "AppSearchSearchSpecConv"

    .line 399
    .line 400
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    .line 402
    .line 403
    goto :goto_156

    .line 404
    :cond_193
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 405
    .line 406
    .line 407
    move-result-object p0

    .line 408
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 409
    .line 410
    .line 411
    move-result-object p0

    .line 412
    :goto_19b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 413
    .line 414
    .line 415
    move-result v1

    .line 416
    if-eqz v1, :cond_1dc

    .line 417
    .line 418
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object v1

    .line 422
    check-cast v1, Ljava/util/Map$Entry;

    .line 423
    .line 424
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto$Builder;

    .line 425
    .line 426
    .line 427
    move-result-object v2

    .line 428
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v3

    .line 432
    check-cast v3, Ljava/lang/String;

    .line 433
    .line 434
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 435
    .line 436
    .line 437
    iget-object v4, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 438
    .line 439
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;

    .line 440
    .line 441
    invoke-static {v4, v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;->-$$Nest$msetAliasSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;Ljava/lang/String;)V

    .line 442
    .line 443
    .line 444
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    move-result-object v1

    .line 448
    check-cast v1, Ljava/lang/Iterable;

    .line 449
    .line 450
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 451
    .line 452
    .line 453
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 454
    .line 455
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;

    .line 456
    .line 457
    invoke-static {v3, v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;->-$$Nest$maddAllSchemaTypes(Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;Ljava/lang/Iterable;)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 461
    .line 462
    .line 463
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 464
    .line 465
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 466
    .line 467
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 468
    .line 469
    .line 470
    move-result-object v2

    .line 471
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;

    .line 472
    .line 473
    invoke-static {v1, v2}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->-$$Nest$maddSchemaTypeAliasMapProtos(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/SchemaTypeAliasMapProto;)V

    .line 474
    .line 475
    .line 476
    goto :goto_19b

    .line 477
    :cond_1dc
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 478
    .line 479
    .line 480
    move-result-object p0

    .line 481
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 482
    .line 483
    return-object p0

    .line 484
    :cond_1e3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 485
    .line 486
    const-string v0, "Invalid result ranking order: "

    .line 487
    .line 488
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 489
    .line 490
    .line 491
    move-result-object v0

    .line 492
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 493
    .line 494
    .line 495
    throw p0

    .line 496
    nop

    .line 497
    :pswitch_data_1f0
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
    .end packed-switch
.end method

.method public final toSearchSpecProto(Z)Lcom/android/server/appsearch/icing/proto/SearchSpecProto;
    .registers 11

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchSpecProto$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mQueryExpression:Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8
    .line 9
    .line 10
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 13
    .line 14
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 20
    .line 21
    .line 22
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 23
    .line 24
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 25
    .line 26
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddAllNamespaceFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V

    .line 27
    .line 28
    .line 29
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 30
    .line 31
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 37
    .line 38
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddAllSchemaTypeFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V

    .line 39
    .line 40
    .line 41
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 42
    .line 43
    check-cast v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 44
    .line 45
    iget-object v2, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 46
    .line 47
    monitor-enter v2

    .line 48
    :try_start_2f
    invoke-virtual {v1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 49
    .line 50
    .line 51
    iget-object v1, v1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 52
    .line 53
    const-string v3, "icing_use_read_only_search"

    .line 54
    .line 55
    const/4 v4, 0x1

    .line 56
    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_2f .. :try_end_3c} :catchall_2e8

    .line 61
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 62
    .line 63
    .line 64
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 65
    .line 66
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 67
    .line 68
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetUseReadOnlySearch(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)V

    .line 69
    .line 70
    .line 71
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 72
    .line 73
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getSearchStringParameters()Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 78
    .line 79
    .line 80
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 81
    .line 82
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 83
    .line 84
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddAllQueryParameterStrings(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V

    .line 85
    .line 86
    .line 87
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 88
    .line 89
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getEmbeddingParameters()Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    const/4 v2, 0x0

    .line 94
    move v3, v2

    .line 95
    :goto_5e
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    if-ge v3, v5, :cond_7b

    .line 100
    .line 101
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v5

    .line 105
    check-cast v5, Landroid/app/appsearch/EmbeddingVector;

    .line 106
    .line 107
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->embeddingVectorToVectorProto(Landroid/app/appsearch/EmbeddingVector;)Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 112
    .line 113
    .line 114
    iget-object v6, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 115
    .line 116
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 117
    .line 118
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddEmbeddingQueryVectors(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;)V

    .line 119
    .line 120
    .line 121
    add-int/lit8 v3, v3, 0x1

    .line 122
    .line 123
    goto :goto_5e

    .line 124
    :cond_7b
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 125
    .line 126
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getFilterProperties()Ljava/util/Map;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    :cond_89
    :goto_89
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-eqz v3, :cond_126

    .line 143
    .line 144
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v3

    .line 148
    check-cast v3, Ljava/util/Map$Entry;

    .line 149
    .line 150
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    check-cast v5, Ljava/lang/String;

    .line 155
    .line 156
    const-string v6, "*"

    .line 157
    .line 158
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v5

    .line 162
    if-eqz v5, :cond_cd

    .line 163
    .line 164
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->newBuilder()Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 165
    .line 166
    .line 167
    move-result-object v5

    .line 168
    const-string v6, "*"

    .line 169
    .line 170
    invoke-virtual {v5, v6}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    check-cast v3, Ljava/lang/Iterable;

    .line 178
    .line 179
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 180
    .line 181
    .line 182
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 183
    .line 184
    check-cast v6, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 185
    .line 186
    invoke-static {v6, v3}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->-$$Nest$maddAllPaths(Lcom/android/server/appsearch/icing/proto/TypePropertyMask;Ljava/lang/Iterable;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 190
    .line 191
    .line 192
    move-result-object v3

    .line 193
    check-cast v3, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 194
    .line 195
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 196
    .line 197
    .line 198
    iget-object v5, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 199
    .line 200
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 201
    .line 202
    invoke-static {v5, v3}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddTypePropertyFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    .line 203
    .line 204
    .line 205
    goto :goto_89

    .line 206
    :cond_cd
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mCurrentSearchSpecPrefixFilters:Ljava/util/Set;

    .line 207
    .line 208
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 209
    .line 210
    .line 211
    move-result-object v5

    .line 212
    :cond_d3
    :goto_d3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 213
    .line 214
    .line 215
    move-result v6

    .line 216
    if-eqz v6, :cond_89

    .line 217
    .line 218
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v6

    .line 222
    check-cast v6, Ljava/lang/String;

    .line 223
    .line 224
    new-instance v7, Ljava/lang/StringBuilder;

    .line 225
    .line 226
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object v6

    .line 236
    check-cast v6, Ljava/lang/String;

    .line 237
    .line 238
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v6

    .line 245
    iget-object v7, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 246
    .line 247
    check-cast v7, Landroid/util/ArraySet;

    .line 248
    .line 249
    invoke-virtual {v7, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 250
    .line 251
    .line 252
    move-result v7

    .line 253
    if-eqz v7, :cond_d3

    .line 254
    .line 255
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->newBuilder()Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 256
    .line 257
    .line 258
    move-result-object v7

    .line 259
    invoke-virtual {v7, v6}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v6

    .line 266
    check-cast v6, Ljava/lang/Iterable;

    .line 267
    .line 268
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 269
    .line 270
    .line 271
    iget-object v8, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 272
    .line 273
    check-cast v8, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 274
    .line 275
    invoke-static {v8, v6}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->-$$Nest$maddAllPaths(Lcom/android/server/appsearch/icing/proto/TypePropertyMask;Ljava/lang/Iterable;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 279
    .line 280
    .line 281
    move-result-object v6

    .line 282
    check-cast v6, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 283
    .line 284
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 285
    .line 286
    .line 287
    iget-object v7, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 288
    .line 289
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 290
    .line 291
    invoke-static {v7, v6}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddTypePropertyFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    .line 292
    .line 293
    .line 294
    goto :goto_d3

    .line 295
    :cond_126
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 296
    .line 297
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getFilterDocumentIds()Ljava/util/List;

    .line 298
    .line 299
    .line 300
    move-result-object v1

    .line 301
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 302
    .line 303
    .line 304
    move-result v3

    .line 305
    if-nez v3, :cond_16f

    .line 306
    .line 307
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 308
    .line 309
    check-cast v3, Landroid/util/ArraySet;

    .line 310
    .line 311
    invoke-virtual {v3}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    :goto_13a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 316
    .line 317
    .line 318
    move-result v5

    .line 319
    if-eqz v5, :cond_16f

    .line 320
    .line 321
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v5

    .line 325
    check-cast v5, Ljava/lang/String;

    .line 326
    .line 327
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->newBuilder()Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup$Builder;

    .line 328
    .line 329
    .line 330
    move-result-object v6

    .line 331
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 332
    .line 333
    .line 334
    iget-object v7, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 335
    .line 336
    check-cast v7, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 337
    .line 338
    invoke-static {v7, v5}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 342
    .line 343
    .line 344
    iget-object v5, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 345
    .line 346
    check-cast v5, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 347
    .line 348
    invoke-static {v5, v1}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->-$$Nest$maddAllDocumentUris(Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;Ljava/lang/Iterable;)V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 352
    .line 353
    .line 354
    move-result-object v5

    .line 355
    check-cast v5, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 356
    .line 357
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 358
    .line 359
    .line 360
    iget-object v6, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 361
    .line 362
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 363
    .line 364
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddDocumentUriFilters(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;)V

    .line 365
    .line 366
    .line 367
    goto :goto_13a

    .line 368
    :cond_16f
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 369
    .line 370
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getTermMatch()I

    .line 371
    .line 372
    .line 373
    move-result v1

    .line 374
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 375
    .line 376
    .line 377
    move-result-object v3

    .line 378
    if-eqz v3, :cond_2dc

    .line 379
    .line 380
    sget-object v5, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 381
    .line 382
    invoke-virtual {v3, v5}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    .line 383
    .line 384
    .line 385
    move-result v5

    .line 386
    if-nez v5, :cond_2dc

    .line 387
    .line 388
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 389
    .line 390
    .line 391
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 392
    .line 393
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 394
    .line 395
    invoke-static {v1, v3}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetTermMatchType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V

    .line 396
    .line 397
    .line 398
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 399
    .line 400
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getDefaultEmbeddingSearchMetricType()I

    .line 401
    .line 402
    .line 403
    move-result v1

    .line 404
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;

    .line 405
    .line 406
    .line 407
    move-result-object v3

    .line 408
    if-eqz v3, :cond_2d0

    .line 409
    .line 410
    sget-object v5, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;

    .line 411
    .line 412
    invoke-virtual {v3, v5}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    .line 413
    .line 414
    .line 415
    move-result v5

    .line 416
    if-nez v5, :cond_2d0

    .line 417
    .line 418
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 419
    .line 420
    .line 421
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 422
    .line 423
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 424
    .line 425
    invoke-static {v1, v3}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetEmbeddingQueryMetricType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;)V

    .line 426
    .line 427
    .line 428
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 429
    .line 430
    if-eqz v1, :cond_258

    .line 431
    .line 432
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->hasNothingToSearch()Z

    .line 433
    .line 434
    .line 435
    move-result v1

    .line 436
    if-nez v1, :cond_258

    .line 437
    .line 438
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNestedConverter:Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 439
    .line 440
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto$Builder;

    .line 441
    .line 442
    .line 443
    move-result-object v3

    .line 444
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mNamespaceCache:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 445
    .line 446
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSchemaCache:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 447
    .line 448
    invoke-virtual {v1, v5, v6, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toResultSpecProto(Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Z)Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 449
    .line 450
    .line 451
    move-result-object v5

    .line 452
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 453
    .line 454
    .line 455
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 456
    .line 457
    check-cast v6, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 458
    .line 459
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->-$$Nest$msetResultSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V

    .line 460
    .line 461
    .line 462
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toScoringSpecProto()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 463
    .line 464
    .line 465
    move-result-object v5

    .line 466
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 467
    .line 468
    .line 469
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 470
    .line 471
    check-cast v6, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 472
    .line 473
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->-$$Nest$msetScoringSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V

    .line 474
    .line 475
    .line 476
    invoke-virtual {v1, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toSearchSpecProto(Z)Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 477
    .line 478
    .line 479
    move-result-object p1

    .line 480
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 481
    .line 482
    .line 483
    iget-object v1, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 484
    .line 485
    check-cast v1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 486
    .line 487
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->-$$Nest$msetSearchSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/SearchSpecProto;)V

    .line 488
    .line 489
    .line 490
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 491
    .line 492
    .line 493
    move-result-object p1

    .line 494
    check-cast p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 495
    .line 496
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 497
    .line 498
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 499
    .line 500
    .line 501
    move-result-object v1

    .line 502
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/JoinSpecProto$Builder;

    .line 503
    .line 504
    .line 505
    move-result-object v3

    .line 506
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 507
    .line 508
    .line 509
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 510
    .line 511
    check-cast v5, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 512
    .line 513
    invoke-static {v5, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->-$$Nest$msetNestedSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 517
    .line 518
    .line 519
    iget-object p1, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 520
    .line 521
    check-cast p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 522
    .line 523
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->-$$Nest$msetParentPropertyExpression(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;)V

    .line 524
    .line 525
    .line 526
    invoke-virtual {v1}, Landroid/app/appsearch/JoinSpec;->getChildPropertyExpression()Ljava/lang/String;

    .line 527
    .line 528
    .line 529
    move-result-object p1

    .line 530
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 531
    .line 532
    .line 533
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 534
    .line 535
    check-cast v5, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 536
    .line 537
    invoke-static {v5, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->-$$Nest$msetChildPropertyExpression(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;Ljava/lang/String;)V

    .line 538
    .line 539
    .line 540
    invoke-virtual {v1}, Landroid/app/appsearch/JoinSpec;->getAggregationScoringStrategy()I

    .line 541
    .line 542
    .line 543
    move-result p1

    .line 544
    if-eq p1, v4, :cond_23c

    .line 545
    .line 546
    const/4 v1, 0x2

    .line 547
    if-eq p1, v1, :cond_239

    .line 548
    .line 549
    const/4 v1, 0x3

    .line 550
    if-eq p1, v1, :cond_236

    .line 551
    .line 552
    const/4 v1, 0x4

    .line 553
    if-eq p1, v1, :cond_233

    .line 554
    .line 555
    const/4 v1, 0x5

    .line 556
    if-eq p1, v1, :cond_230

    .line 557
    .line 558
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 559
    .line 560
    goto :goto_23e

    .line 561
    :cond_230
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->SUM:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 562
    .line 563
    goto :goto_23e

    .line 564
    :cond_233
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->MAX:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 565
    .line 566
    goto :goto_23e

    .line 567
    :cond_236
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->AVG:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 568
    .line 569
    goto :goto_23e

    .line 570
    :cond_239
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->MIN:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 571
    .line 572
    goto :goto_23e

    .line 573
    :cond_23c
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;->COUNT:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;

    .line 574
    .line 575
    :goto_23e
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 576
    .line 577
    .line 578
    iget-object v1, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 579
    .line 580
    check-cast v1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 581
    .line 582
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;->-$$Nest$msetAggregationScoringStrategy(Lcom/android/server/appsearch/icing/proto/JoinSpecProto;Lcom/android/server/appsearch/icing/proto/JoinSpecProto$AggregationScoringStrategy$Code;)V

    .line 583
    .line 584
    .line 585
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 586
    .line 587
    .line 588
    move-result-object p1

    .line 589
    check-cast p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto;

    .line 590
    .line 591
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 592
    .line 593
    .line 594
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 595
    .line 596
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 597
    .line 598
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetJoinSpec(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/JoinSpecProto;)V

    .line 599
    .line 600
    .line 601
    :cond_258
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 602
    .line 603
    invoke-virtual {p1}, Landroid/app/appsearch/SearchSpec;->isListFilterHasPropertyFunctionEnabled()Z

    .line 604
    .line 605
    .line 606
    move-result p1

    .line 607
    if-eqz p1, :cond_265

    .line 608
    .line 609
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mIcingOptionsConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 610
    .line 611
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 612
    .line 613
    .line 614
    :cond_265
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 615
    .line 616
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getEnabledFeatures()Ljava/util/List;

    .line 617
    .line 618
    .line 619
    move-result-object p0

    .line 620
    new-instance p1, Ljava/util/ArrayList;

    .line 621
    .line 622
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 623
    .line 624
    .line 625
    move v1, v2

    .line 626
    :goto_271
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 627
    .line 628
    .line 629
    move-result v3

    .line 630
    if-ge v1, v3, :cond_28c

    .line 631
    .line 632
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 633
    .line 634
    .line 635
    move-result-object v3

    .line 636
    check-cast v3, Ljava/lang/String;

    .line 637
    .line 638
    sget-object v4, Landroid/app/appsearch/FeatureConstants;->SCORABLE_FEATURE_SET:Ljava/util/Set;

    .line 639
    .line 640
    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 641
    .line 642
    .line 643
    move-result v4

    .line 644
    if-eqz v4, :cond_286

    .line 645
    .line 646
    goto :goto_289

    .line 647
    :cond_286
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 648
    .line 649
    .line 650
    :goto_289
    add-int/lit8 v1, v1, 0x1

    .line 651
    .line 652
    goto :goto_271

    .line 653
    :cond_28c
    new-instance p0, Ljava/util/ArrayList;

    .line 654
    .line 655
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 656
    .line 657
    .line 658
    :goto_291
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 659
    .line 660
    .line 661
    move-result v1

    .line 662
    if-ge v2, v1, :cond_2bf

    .line 663
    .line 664
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 665
    .line 666
    .line 667
    move-result-object v1

    .line 668
    check-cast v1, Ljava/lang/String;

    .line 669
    .line 670
    const-string v3, "LIST_FILTER_HAS_PROPERTY_FUNCTION"

    .line 671
    .line 672
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 673
    .line 674
    .line 675
    move-result v3

    .line 676
    if-eqz v3, :cond_2ab

    .line 677
    .line 678
    const-string v1, "HAS_PROPERTY_FUNCTION"

    .line 679
    .line 680
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 681
    .line 682
    .line 683
    goto :goto_2bc

    .line 684
    :cond_2ab
    const-string v3, "LIST_FILTER_MATCH_SCORE_EXPRESSION_FUNCTION"

    .line 685
    .line 686
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 687
    .line 688
    .line 689
    move-result v3

    .line 690
    if-eqz v3, :cond_2b9

    .line 691
    .line 692
    const-string v1, "MATCH_SCORE_EXPRESSION_FUNCTION"

    .line 693
    .line 694
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    .line 696
    .line 697
    goto :goto_2bc

    .line 698
    :cond_2b9
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 699
    .line 700
    .line 701
    :goto_2bc
    add-int/lit8 v2, v2, 0x1

    .line 702
    .line 703
    goto :goto_291

    .line 704
    :cond_2bf
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 705
    .line 706
    .line 707
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 708
    .line 709
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 710
    .line 711
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$maddAllEnabledFeatures(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/Iterable;)V

    .line 712
    .line 713
    .line 714
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 715
    .line 716
    .line 717
    move-result-object p0

    .line 718
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 719
    .line 720
    return-object p0

    .line 721
    :cond_2d0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 722
    .line 723
    const-string p1, "Invalid embedding search metric type: "

    .line 724
    .line 725
    invoke-static {p1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 726
    .line 727
    .line 728
    move-result-object p1

    .line 729
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 730
    .line 731
    .line 732
    throw p0

    .line 733
    :cond_2dc
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 734
    .line 735
    const-string p1, "Invalid term match type: "

    .line 736
    .line 737
    invoke-static {p1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 738
    .line 739
    .line 740
    move-result-object p1

    .line 741
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 742
    .line 743
    .line 744
    throw p0

    .line 745
    :catchall_2e8
    move-exception p0

    .line 746
    :try_start_2e9
    monitor-exit v2
    :try_end_2ea
    .catchall {:try_start_2e9 .. :try_end_2ea} :catchall_2e8

    .line 747
    throw p0
.end method
