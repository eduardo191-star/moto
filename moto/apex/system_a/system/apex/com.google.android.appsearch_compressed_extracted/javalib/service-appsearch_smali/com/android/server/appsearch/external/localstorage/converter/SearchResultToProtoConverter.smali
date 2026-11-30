.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static collectParentTypeMap(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Ljava/util/Map;)V
    .registers 9

    .line 1
    invoke-interface {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getSchema()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    move-object v1, p3

    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_49

    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-interface {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getSchema()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    iget-object v2, p2, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 37
    .line 38
    check-cast v2, Landroid/util/ArrayMap;

    .line 39
    .line 40
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Ljava/util/Map;

    .line 45
    .line 46
    if-nez v2, :cond_32

    .line 47
    .line 48
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 49
    .line 50
    goto :goto_3c

    .line 51
    :cond_32
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    check-cast v0, Ljava/util/List;

    .line 56
    .line 57
    if-nez v0, :cond_3c

    .line 58
    .line 59
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 60
    .line 61
    :cond_3c
    :goto_3c
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-nez v2, :cond_49

    .line 66
    .line 67
    invoke-interface {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getSchema()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {v1, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :cond_49
    const/4 v0, 0x0

    .line 75
    move v1, v0

    .line 76
    :goto_4b
    invoke-interface {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getPropertiesCount()I

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    if-ge v1, v2, :cond_69

    .line 81
    .line 82
    invoke-interface {p0, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    move v3, v0

    .line 87
    :goto_56
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValuesCount()I

    .line 88
    .line 89
    .line 90
    move-result v4

    .line 91
    if-ge v3, v4, :cond_66

    .line 92
    .line 93
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValues(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-static {v4, p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->collectParentTypeMap(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Ljava/util/Map;)V

    .line 98
    .line 99
    .line 100
    add-int/lit8 v3, v3, 0x1

    .line 101
    .line 102
    goto :goto_56

    .line 103
    :cond_66
    add-int/lit8 v1, v1, 0x1

    .line 104
    .line 105
    goto :goto_4b

    .line 106
    :cond_69
    return-void
.end method

.method public static toSearchResultPage(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResultPage;
    .registers 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    :goto_a
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ge v1, v2, :cond_1e

    .line 16
    .line 17
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResults(I)Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v2, p1, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->toUnprefixedSearchResult(Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResult;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_a

    .line 31
    :cond_1e
    new-instance p1, Landroid/app/appsearch/SearchResultPage;

    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 34
    .line 35
    .line 36
    move-result-wide v1

    .line 37
    invoke-direct {p1, v1, v2, v0}, Landroid/app/appsearch/SearchResultPage;-><init>(JLjava/util/List;)V

    .line 38
    .line 39
    .line 40
    return-object p1
.end method

.method public static toUnprefixedSearchResult(Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResult;
    .registers 16

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 10
    .line 11
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-static {v0, v1, p1, p2}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toGenericDocument(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/GenericDocument;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    new-instance v3, Landroid/app/appsearch/SearchResult$Builder;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getDatabaseName(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    invoke-direct {v3, v4, v5}, Landroid/app/appsearch/SearchResult$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3, v2}, Landroid/app/appsearch/SearchResult$Builder;->setGenericDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/SearchResult$Builder;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getScore()D

    .line 37
    .line 38
    .line 39
    move-result-wide v3

    .line 40
    invoke-virtual {v2, v3, v4}, Landroid/app/appsearch/SearchResult$Builder;->setRankingSignal(D)Landroid/app/appsearch/SearchResult$Builder;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    const/4 v3, 0x0

    .line 45
    move v4, v3

    .line 46
    :goto_2d
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getAdditionalScoresCount()I

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    if-ge v4, v5, :cond_3d

    .line 51
    .line 52
    invoke-virtual {p0, v4}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getAdditionalScores(I)D

    .line 53
    .line 54
    .line 55
    move-result-wide v5

    .line 56
    invoke-virtual {v2, v5, v6}, Landroid/app/appsearch/SearchResult$Builder;->addInformationalRankingSignal(D)Landroid/app/appsearch/SearchResult$Builder;

    .line 57
    .line 58
    .line 59
    add-int/lit8 v4, v4, 0x1

    .line 60
    .line 61
    goto :goto_2d

    .line 62
    :cond_3d
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->hasSnippet()Z

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    if-eqz v4, :cond_e5

    .line 67
    .line 68
    move v4, v3

    .line 69
    :goto_44
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getSnippet()Lcom/android/server/appsearch/icing/proto/SnippetProto;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SnippetProto;->getEntriesCount()I

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    if-ge v4, v5, :cond_e5

    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getSnippet()Lcom/android/server/appsearch/icing/proto/SnippetProto;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    invoke-virtual {v5, v4}, Lcom/android/server/appsearch/icing/proto/SnippetProto;->getEntries(I)Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;

    .line 84
    .line 85
    .line 86
    move-result-object v5

    .line 87
    move v6, v3

    .line 88
    :goto_57
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getSnippetMatchesCount()I

    .line 89
    .line 90
    .line 91
    move-result v7

    .line 92
    if-ge v6, v7, :cond_aa

    .line 93
    .line 94
    invoke-virtual {v5, v6}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getSnippetMatches(I)Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getPropertyName()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getExactMatchUtf16Position()I

    .line 103
    .line 104
    .line 105
    move-result v9

    .line 106
    new-instance v10, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 107
    .line 108
    invoke-direct {v10, v8}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    new-instance v8, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 112
    .line 113
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getExactMatchUtf16Length()I

    .line 114
    .line 115
    .line 116
    move-result v11

    .line 117
    add-int/2addr v11, v9

    .line 118
    invoke-direct {v8, v9, v11}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v10, v8}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->setExactMatchRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 122
    .line 123
    .line 124
    move-result-object v8

    .line 125
    new-instance v10, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 126
    .line 127
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getSubmatchUtf16Length()I

    .line 128
    .line 129
    .line 130
    move-result v11

    .line 131
    add-int/2addr v11, v9

    .line 132
    invoke-direct {v10, v9, v11}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v8, v10}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->setSubmatchRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 136
    .line 137
    .line 138
    move-result-object v8

    .line 139
    new-instance v9, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 140
    .line 141
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getWindowUtf16Position()I

    .line 142
    .line 143
    .line 144
    move-result v10

    .line 145
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getWindowUtf16Position()I

    .line 146
    .line 147
    .line 148
    move-result v11

    .line 149
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->getWindowUtf16Length()I

    .line 150
    .line 151
    .line 152
    move-result v7

    .line 153
    add-int/2addr v7, v11

    .line 154
    invoke-direct {v9, v10, v7}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v8, v9}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->setSnippetRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 158
    .line 159
    .line 160
    move-result-object v7

    .line 161
    invoke-virtual {v7}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->build()Landroid/app/appsearch/SearchResult$MatchInfo;

    .line 162
    .line 163
    .line 164
    move-result-object v7

    .line 165
    invoke-virtual {v2, v7}, Landroid/app/appsearch/SearchResult$Builder;->addMatchInfo(Landroid/app/appsearch/SearchResult$MatchInfo;)Landroid/app/appsearch/SearchResult$Builder;

    .line 166
    .line 167
    .line 168
    add-int/lit8 v6, v6, 0x1

    .line 169
    .line 170
    goto :goto_57

    .line 171
    :cond_aa
    move v6, v3

    .line 172
    :goto_ab
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getEmbeddingMatchesCount()I

    .line 173
    .line 174
    .line 175
    move-result v7

    .line 176
    if-ge v6, v7, :cond_e1

    .line 177
    .line 178
    invoke-virtual {v5, v6}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getEmbeddingMatches(I)Lcom/android/server/appsearch/icing/proto/EmbeddingMatchSnippetProto;

    .line 179
    .line 180
    .line 181
    move-result-object v7

    .line 182
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SnippetProto$EntryProto;->getPropertyName()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v8

    .line 186
    new-instance v9, Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 187
    .line 188
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/EmbeddingMatchSnippetProto;->getSemanticScore()D

    .line 189
    .line 190
    .line 191
    move-result-wide v10

    .line 192
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/EmbeddingMatchSnippetProto;->getEmbeddingQueryVectorIndex()I

    .line 193
    .line 194
    .line 195
    move-result v12

    .line 196
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/EmbeddingMatchSnippetProto;->getEmbeddingQueryMetricType()Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto$EmbeddingQueryMetricType$Code;->getNumber()I

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    invoke-direct {v9, v10, v11, v12, v7}, Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;-><init>(DII)V

    .line 205
    .line 206
    .line 207
    new-instance v7, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 208
    .line 209
    invoke-direct {v7, v8}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;-><init>(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v7, v9}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->setEmbeddingMatch(Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;

    .line 213
    .line 214
    .line 215
    move-result-object v7

    .line 216
    invoke-virtual {v7}, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->build()Landroid/app/appsearch/SearchResult$MatchInfo;

    .line 217
    .line 218
    .line 219
    move-result-object v7

    .line 220
    invoke-virtual {v2, v7}, Landroid/app/appsearch/SearchResult$Builder;->addMatchInfo(Landroid/app/appsearch/SearchResult$MatchInfo;)Landroid/app/appsearch/SearchResult$Builder;

    .line 221
    .line 222
    .line 223
    add-int/lit8 v6, v6, 0x1

    .line 224
    .line 225
    goto :goto_ab

    .line 226
    :cond_e1
    add-int/lit8 v4, v4, 0x1

    .line 227
    .line 228
    goto/16 :goto_44

    .line 229
    .line 230
    :cond_e5
    :goto_e5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getJoinedResultsCount()I

    .line 231
    .line 232
    .line 233
    move-result v4

    .line 234
    if-ge v3, v4, :cond_108

    .line 235
    .line 236
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getJoinedResults(I)Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;

    .line 237
    .line 238
    .line 239
    move-result-object v4

    .line 240
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getJoinedResultsCount()I

    .line 241
    .line 242
    .line 243
    move-result v5

    .line 244
    if-nez v5, :cond_ff

    .line 245
    .line 246
    invoke-static {v4, p1, p2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->toUnprefixedSearchResult(Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResult;

    .line 247
    .line 248
    .line 249
    move-result-object v4

    .line 250
    invoke-virtual {v2, v4}, Landroid/app/appsearch/SearchResult$Builder;->addJoinedResult(Landroid/app/appsearch/SearchResult;)Landroid/app/appsearch/SearchResult$Builder;

    .line 251
    .line 252
    .line 253
    add-int/lit8 v3, v3, 0x1

    .line 254
    .line 255
    goto :goto_e5

    .line 256
    :cond_ff
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 257
    .line 258
    const/4 p1, 0x2

    .line 259
    const-string p2, "Nesting joined results within joined results not allowed."

    .line 260
    .line 261
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 262
    .line 263
    .line 264
    throw p0

    .line 265
    :cond_108
    check-cast p2, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 266
    .line 267
    invoke-virtual {p2}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->shouldRetrieveParentInfo()Z

    .line 268
    .line 269
    .line 270
    move-result p0

    .line 271
    if-eqz p0, :cond_11b

    .line 272
    .line 273
    new-instance p0, Landroid/util/ArrayMap;

    .line 274
    .line 275
    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 276
    .line 277
    .line 278
    invoke-static {v0, v1, p1, p0}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->collectParentTypeMap(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Ljava/util/Map;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v2, p0}, Landroid/app/appsearch/SearchResult$Builder;->setParentTypeMap(Ljava/util/Map;)Landroid/app/appsearch/SearchResult$Builder;

    .line 282
    .line 283
    .line 284
    :cond_11b
    invoke-virtual {v2}, Landroid/app/appsearch/SearchResult$Builder;->build()Landroid/app/appsearch/SearchResult;

    .line 285
    .line 286
    .line 287
    move-result-object p0

    .line 288
    return-object p0
.end method
