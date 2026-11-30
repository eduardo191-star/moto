.class public Lcom/android/server/appsearch/external/localstorage/SchemaCache;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

.field public mSchemaMap:Ljava/util/Map;

.field public mSchemaParentToChildrenMap:Ljava/util/Map;


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 10
    .line 11
    new-instance v1, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 17
    .line 18
    new-instance v1, Landroid/util/ArrayMap;

    .line 19
    .line 20
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 24
    .line 25
    new-instance v1, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->rebuildCache()V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public static collectParentTypeInDegrees(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V
    .registers 9

    .line 1
    move-object v0, p2

    .line 2
    check-cast v0, Landroid/util/ArraySet;

    .line 3
    .line 4
    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_a

    .line 9
    .line 10
    goto :goto_44

    .line 11
    :cond_a
    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 19
    .line 20
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    move v1, v0

    .line 25
    :goto_18
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-ge v1, v2, :cond_44

    .line 30
    .line 31
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypes(I)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    move-object v3, p3

    .line 36
    check-cast v3, Landroid/util/ArrayMap;

    .line 37
    .line 38
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    check-cast v4, Ljava/lang/Integer;

    .line 43
    .line 44
    if-nez v4, :cond_31

    .line 45
    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    :cond_31
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    add-int/lit8 v4, v4, 0x1

    .line 55
    .line 56
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    invoke-virtual {v3, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    invoke-static {v2, p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->collectParentTypeInDegrees(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    .line 64
    .line 65
    .line 66
    add-int/lit8 v1, v1, 0x1

    .line 67
    .line 68
    goto :goto_18

    .line 69
    :cond_44
    :goto_44
    return-void
.end method


# virtual methods
.method public final addToSchemaMap(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Ljava/util/Map;

    .line 13
    .line 14
    if-nez v0, :cond_1b

    .line 15
    .line 16
    new-instance v0, Landroid/util/ArrayMap;

    .line 17
    .line 18
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 22
    .line 23
    check-cast p0, Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-virtual {p0, p2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    :cond_1b
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Ljava/util/Map;

    .line 11
    .line 12
    if-nez p0, :cond_f

    .line 13
    .line 14
    sget-object p0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 15
    .line 16
    :cond_f
    return-object p0
.end method

.method public final rebuildCache()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    check-cast v0, Ljava/util/Map;

    .line 7
    .line 8
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 12
    .line 13
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    check-cast v0, Ljava/util/Map;

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 19
    .line 20
    .line 21
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 22
    .line 23
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    check-cast v0, Ljava/util/Map;

    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_33

    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    check-cast v1, Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->rebuildCacheForPrefix(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    goto :goto_23

    .line 52
    :cond_33
    return-void
.end method

.method public final rebuildCacheForPrefix(Ljava/lang/String;)V
    .registers 15

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    check-cast v0, Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 15
    .line 16
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    check-cast v0, Landroid/util/ArrayMap;

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 25
    .line 26
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    check-cast v0, Landroid/util/ArrayMap;

    .line 30
    .line 31
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Ljava/util/Map;

    .line 36
    .line 37
    if-nez v0, :cond_28

    .line 38
    .line 39
    goto/16 :goto_10b

    .line 40
    .line 41
    :cond_28
    new-instance v1, Landroid/util/ArrayMap;

    .line 42
    .line 43
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    :cond_35
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    const/4 v4, 0x0

    .line 59
    if-eqz v3, :cond_66

    .line 60
    .line 61
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 66
    .line 67
    :goto_42
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    if-ge v4, v5, :cond_35

    .line 72
    .line 73
    invoke-virtual {v3, v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypes(I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    invoke-virtual {v1, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v6

    .line 81
    check-cast v6, Ljava/util/List;

    .line 82
    .line 83
    if-nez v6, :cond_5c

    .line 84
    .line 85
    new-instance v6, Ljava/util/ArrayList;

    .line 86
    .line 87
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    :cond_5c
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    add-int/lit8 v4, v4, 0x1

    .line 101
    .line 102
    goto :goto_42

    .line 103
    :cond_66
    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 104
    .line 105
    .line 106
    move-result v2

    .line 107
    if-nez v2, :cond_76

    .line 108
    .line 109
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 110
    .line 111
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    check-cast v2, Landroid/util/ArrayMap;

    .line 115
    .line 116
    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    :cond_76
    new-instance v1, Landroid/util/ArrayMap;

    .line 120
    .line 121
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 122
    .line 123
    .line 124
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    :cond_83
    :goto_83
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 133
    .line 134
    .line 135
    move-result v3

    .line 136
    if-eqz v3, :cond_fe

    .line 137
    .line 138
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 143
    .line 144
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 145
    .line 146
    .line 147
    move-result v5

    .line 148
    if-lez v5, :cond_83

    .line 149
    .line 150
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    new-instance v6, Landroid/util/ArrayMap;

    .line 159
    .line 160
    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    .line 161
    .line 162
    .line 163
    new-instance v7, Landroid/util/ArraySet;

    .line 164
    .line 165
    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    .line 166
    .line 167
    .line 168
    invoke-static {v3, v0, v7, v6}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->collectParentTypeInDegrees(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    .line 169
    .line 170
    .line 171
    new-instance v7, Ljava/util/ArrayList;

    .line 172
    .line 173
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 174
    .line 175
    .line 176
    new-instance v8, Ljava/util/ArrayDeque;

    .line 177
    .line 178
    invoke-direct {v8}, Ljava/util/ArrayDeque;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-interface {v8, v3}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    :cond_b7
    invoke-interface {v8}, Ljava/util/Queue;->isEmpty()Z

    .line 185
    .line 186
    .line 187
    move-result v3

    .line 188
    if-nez v3, :cond_fa

    .line 189
    .line 190
    invoke-virtual {v8}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v3

    .line 194
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v3

    .line 198
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 199
    .line 200
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move v9, v4

    .line 204
    :goto_cb
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 205
    .line 206
    .line 207
    move-result v10

    .line 208
    if-ge v9, v10, :cond_b7

    .line 209
    .line 210
    invoke-virtual {v3, v9}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypes(I)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v10

    .line 214
    invoke-virtual {v6, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v11

    .line 218
    check-cast v11, Ljava/lang/Integer;

    .line 219
    .line 220
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 224
    .line 225
    .line 226
    move-result v11

    .line 227
    add-int/lit8 v11, v11, -0x1

    .line 228
    .line 229
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 230
    .line 231
    .line 232
    move-result-object v12

    .line 233
    invoke-virtual {v6, v10, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    if-nez v11, :cond_f7

    .line 237
    .line 238
    invoke-static {v10}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v11

    .line 242
    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    invoke-interface {v8, v10}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    :cond_f7
    add-int/lit8 v9, v9, 0x1

    .line 249
    .line 250
    goto :goto_cb

    .line 251
    :cond_fa
    invoke-virtual {v1, v5, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    goto :goto_83

    .line 255
    :cond_fe
    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 256
    .line 257
    .line 258
    move-result v0

    .line 259
    if-nez v0, :cond_10b

    .line 260
    .line 261
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 262
    .line 263
    check-cast p0, Landroid/util/ArrayMap;

    .line 264
    .line 265
    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    :cond_10b
    :goto_10b
    return-void
.end method
