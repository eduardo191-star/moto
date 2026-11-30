.class public abstract Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static shouldTransformSearchResult(Landroid/app/appsearch/SearchResult;)Z
    .registers 5

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getDatabaseName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    sget-object v3, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->CORP_CONTENT_URI:Landroid/net/Uri;

    .line 18
    .line 19
    const-string v3, "builtin:Person"

    .line 20
    .line 21
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_2b

    .line 26
    .line 27
    const-string v2, "android"

    .line 28
    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_2b

    .line 34
    .line 35
    const-string v0, "contacts"

    .line 36
    .line 37
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_2b

    .line 42
    .line 43
    goto :goto_43

    .line 44
    :cond_2b
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getJoinedResults()Ljava/util/List;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    const/4 v0, 0x0

    .line 49
    move v1, v0

    .line 50
    :goto_31
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-ge v1, v2, :cond_48

    .line 55
    .line 56
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    check-cast v2, Landroid/app/appsearch/SearchResult;

    .line 61
    .line 62
    invoke-static {v2}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->shouldTransformSearchResult(Landroid/app/appsearch/SearchResult;)Z

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    if-eqz v2, :cond_45

    .line 67
    .line 68
    :goto_43
    const/4 p0, 0x1

    .line 69
    return p0

    .line 70
    :cond_45
    add-int/lit8 v1, v1, 0x1

    .line 71
    .line 72
    goto :goto_31

    .line 73
    :cond_48
    return v0
.end method

.method public static transformDocument(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;
    .registers 6

    .line 1
    invoke-virtual {p2}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->CORP_CONTENT_URI:Landroid/net/Uri;

    .line 6
    .line 7
    const-string v1, "builtin:Person"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_64

    .line 14
    .line 15
    const-string v0, "android"

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_64

    .line 22
    .line 23
    const-string p0, "contacts"

    .line 24
    .line 25
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_64

    .line 30
    .line 31
    const-string p0, "imageUri"

    .line 32
    .line 33
    invoke-virtual {p2, p0}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    const-string v0, "externalUri"

    .line 38
    .line 39
    invoke-virtual {p2, v0}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    if-nez p1, :cond_2f

    .line 44
    .line 45
    if-nez v1, :cond_2f

    .line 46
    .line 47
    return-object p2

    .line 48
    :cond_2f
    new-instance v2, Landroid/app/appsearch/GenericDocument$Builder;

    .line 49
    .line 50
    invoke-direct {v2, p2}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 51
    .line 52
    .line 53
    if-eqz p1, :cond_52

    .line 54
    .line 55
    :try_start_36
    invoke-virtual {p2}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 60
    .line 61
    .line 62
    move-result-wide p1

    .line 63
    invoke-static {p1, p2}, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->getCorpImageUri(J)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    filled-new-array {p1}, [Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    invoke-virtual {v2, p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    :try_end_49
    .catch Ljava/lang/NumberFormatException; {:try_start_36 .. :try_end_49} :catch_4a

    .line 72
    .line 73
    .line 74
    goto :goto_52

    .line 75
    :catch_4a
    move-exception p0

    .line 76
    const-string p1, "AppSearchPersonEnterpri"

    .line 77
    .line 78
    const-string p2, "Failed to set imageUri property"

    .line 79
    .line 80
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    :cond_52
    :goto_52
    if-eqz v1, :cond_5f

    .line 84
    .line 85
    invoke-static {v1}, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->getCorpLookupUri(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    filled-new-array {p0}, [Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-virtual {v2, v0, p0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 94
    .line 95
    .line 96
    :cond_5f
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0

    .line 101
    :cond_64
    return-object p2
.end method

.method public static transformSearchResult(Landroid/app/appsearch/SearchResult;)Landroid/app/appsearch/SearchResult;
    .registers 7

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getPackageName()Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getDatabaseName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    sget-object v3, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->CORP_CONTENT_URI:Landroid/net/Uri;

    .line 21
    .line 22
    const-string v3, "builtin:Person"

    .line 23
    .line 24
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    const/4 v3, 0x0

    .line 29
    const/4 v4, 0x1

    .line 30
    if-eqz v2, :cond_31

    .line 31
    .line 32
    const-string v2, "android"

    .line 33
    .line 34
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_31

    .line 39
    .line 40
    const-string v0, "contacts"

    .line 41
    .line 42
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_31

    .line 47
    .line 48
    move v0, v4

    .line 49
    goto :goto_32

    .line 50
    :cond_31
    move v0, v3

    .line 51
    :goto_32
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getJoinedResults()Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    move v2, v3

    .line 56
    :goto_37
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 57
    .line 58
    .line 59
    move-result v5

    .line 60
    if-ge v2, v5, :cond_4d

    .line 61
    .line 62
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    check-cast v5, Landroid/app/appsearch/SearchResult;

    .line 67
    .line 68
    invoke-static {v5}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->shouldTransformSearchResult(Landroid/app/appsearch/SearchResult;)Z

    .line 69
    .line 70
    .line 71
    move-result v5

    .line 72
    if-eqz v5, :cond_4a

    .line 73
    .line 74
    goto :goto_4e

    .line 75
    :cond_4a
    add-int/lit8 v2, v2, 0x1

    .line 76
    .line 77
    goto :goto_37

    .line 78
    :cond_4d
    move v4, v3

    .line 79
    :goto_4e
    if-nez v0, :cond_53

    .line 80
    .line 81
    if-nez v4, :cond_53

    .line 82
    .line 83
    return-object p0

    .line 84
    :cond_53
    new-instance v1, Landroid/app/appsearch/SearchResult$Builder;

    .line 85
    .line 86
    invoke-direct {v1, p0}, Landroid/app/appsearch/SearchResult$Builder;-><init>(Landroid/app/appsearch/SearchResult;)V

    .line 87
    .line 88
    .line 89
    if-eqz v0, :cond_6d

    .line 90
    .line 91
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getPackageName()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getDatabaseName()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    invoke-static {v0, v2, v5}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformDocument(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-virtual {v1, v0}, Landroid/app/appsearch/SearchResult$Builder;->setGenericDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/SearchResult$Builder;

    .line 108
    .line 109
    .line 110
    :cond_6d
    if-eqz v4, :cond_8c

    .line 111
    .line 112
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResult;->getJoinedResults()Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-virtual {v1}, Landroid/app/appsearch/SearchResult$Builder;->clearJoinedResults()Landroid/app/appsearch/SearchResult$Builder;

    .line 117
    .line 118
    .line 119
    :goto_76
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    if-ge v3, v0, :cond_8c

    .line 124
    .line 125
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    check-cast v0, Landroid/app/appsearch/SearchResult;

    .line 130
    .line 131
    invoke-static {v0}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformSearchResult(Landroid/app/appsearch/SearchResult;)Landroid/app/appsearch/SearchResult;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-virtual {v1, v0}, Landroid/app/appsearch/SearchResult$Builder;->addJoinedResult(Landroid/app/appsearch/SearchResult;)Landroid/app/appsearch/SearchResult$Builder;

    .line 136
    .line 137
    .line 138
    add-int/lit8 v3, v3, 0x1

    .line 139
    .line 140
    goto :goto_76

    .line 141
    :cond_8c
    invoke-virtual {v1}, Landroid/app/appsearch/SearchResult$Builder;->build()Landroid/app/appsearch/SearchResult;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    return-object p0
.end method

.method public static transformSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/SearchResultPage;
    .registers 6

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    move v2, v1

    .line 7
    :goto_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    if-ge v2, v3, :cond_44

    .line 12
    .line 13
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Landroid/app/appsearch/SearchResult;

    .line 18
    .line 19
    invoke-static {v3}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->shouldTransformSearchResult(Landroid/app/appsearch/SearchResult;)Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-eqz v3, :cond_41

    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-instance v2, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 32
    .line 33
    .line 34
    :goto_21
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    if-ge v1, v3, :cond_37

    .line 39
    .line 40
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    check-cast v3, Landroid/app/appsearch/SearchResult;

    .line 45
    .line 46
    invoke-static {v3}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformSearchResult(Landroid/app/appsearch/SearchResult;)Landroid/app/appsearch/SearchResult;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    add-int/lit8 v1, v1, 0x1

    .line 54
    .line 55
    goto :goto_21

    .line 56
    :cond_37
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 57
    .line 58
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 59
    .line 60
    .line 61
    move-result-wide v3

    .line 62
    invoke-direct {v0, v3, v4, v2}, Landroid/app/appsearch/SearchResultPage;-><init>(JLjava/util/List;)V

    .line 63
    .line 64
    .line 65
    return-object v0

    .line 66
    :cond_41
    add-int/lit8 v2, v2, 0x1

    .line 67
    .line 68
    goto :goto_6

    .line 69
    :cond_44
    return-object p0
.end method
