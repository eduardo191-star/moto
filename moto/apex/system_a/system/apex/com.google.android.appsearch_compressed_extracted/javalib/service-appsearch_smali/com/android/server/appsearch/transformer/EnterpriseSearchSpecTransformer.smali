.class public abstract Lcom/android/server/appsearch/transformer/EnterpriseSearchSpecTransformer;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static transformPropertiesMap(Ljava/util/Map;)V
    .registers 3

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->CORP_CONTENT_URI:Landroid/net/Uri;

    .line 5
    .line 6
    const-string v0, "builtin:Person"

    .line 7
    .line 8
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/List;

    .line 13
    .line 14
    invoke-static {v1}, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->getAccessibleProperties(Ljava/util/List;)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static transformSearchSpec(Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchSpec;
    .registers 7

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterSchemas()Ljava/util/List;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x1

    .line 13
    const/4 v3, 0x0

    .line 14
    const-string v4, "builtin:Person"

    .line 15
    .line 16
    if-nez v1, :cond_1a

    .line 17
    .line 18
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_18

    .line 23
    .line 24
    goto :goto_1a

    .line 25
    :cond_18
    move v0, v3

    .line 26
    goto :goto_1b

    .line 27
    :cond_1a
    :goto_1a
    move v0, v2

    .line 28
    :goto_1b
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    if-eqz v1, :cond_36

    .line 33
    .line 34
    invoke-virtual {v1}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec;->getFilterSchemas()Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-nez v5, :cond_37

    .line 47
    .line 48
    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-eqz v1, :cond_36

    .line 53
    .line 54
    goto :goto_37

    .line 55
    :cond_36
    move v2, v3

    .line 56
    :cond_37
    :goto_37
    if-nez v0, :cond_3c

    .line 57
    .line 58
    if-nez v2, :cond_3c

    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance v1, Landroid/app/appsearch/SearchSpec$Builder;

    .line 62
    .line 63
    invoke-direct {v1, p0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>(Landroid/app/appsearch/SearchSpec;)V

    .line 64
    .line 65
    .line 66
    if-eqz v0, :cond_67

    .line 67
    .line 68
    sget-object v0, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->CORP_CONTENT_URI:Landroid/net/Uri;

    .line 69
    .line 70
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getProjections()Ljava/util/Map;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getFilterProperties()Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Ljava/util/List;

    .line 83
    .line 84
    invoke-static {v0}, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->getAccessibleProperties(Ljava/util/List;)Ljava/util/List;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-virtual {v1, v4, v0}, Landroid/app/appsearch/SearchSpec$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 89
    .line 90
    .line 91
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    check-cast v0, Ljava/util/List;

    .line 96
    .line 97
    invoke-static {v0}, Lcom/android/server/appsearch/transformer/PersonEnterpriseTransformer;->getAccessibleProperties(Ljava/util/List;)Ljava/util/List;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-virtual {v1, v4, v0}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterProperties(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 102
    .line 103
    .line 104
    :cond_67
    if-eqz v2, :cond_88

    .line 105
    .line 106
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    new-instance v0, Landroid/app/appsearch/JoinSpec$Builder;

    .line 111
    .line 112
    invoke-direct {v0, p0}, Landroid/app/appsearch/JoinSpec$Builder;-><init>(Landroid/app/appsearch/JoinSpec;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0}, Landroid/app/appsearch/JoinSpec;->getNestedQuery()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-virtual {p0}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-static {p0}, Lcom/android/server/appsearch/transformer/EnterpriseSearchSpecTransformer;->transformSearchSpec(Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchSpec;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    invoke-virtual {v0, v2, p0}, Landroid/app/appsearch/JoinSpec$Builder;->setNestedSearch(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/JoinSpec$Builder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Landroid/app/appsearch/JoinSpec$Builder;->build()Landroid/app/appsearch/JoinSpec;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-virtual {v1, p0}, Landroid/app/appsearch/SearchSpec$Builder;->setJoinSpec(Landroid/app/appsearch/JoinSpec;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 135
    .line 136
    .line 137
    :cond_88
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    return-object p0
.end method
