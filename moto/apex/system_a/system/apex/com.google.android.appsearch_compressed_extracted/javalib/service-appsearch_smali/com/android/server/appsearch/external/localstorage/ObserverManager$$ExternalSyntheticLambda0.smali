.class public final synthetic Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Ljava/util/Map;

.field public synthetic f$1:Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

.field public synthetic f$2:Ljava/util/Map;


# virtual methods
.method public final run()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    .line 6
    .line 7
    check-cast v0, Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    const-string v3, "ObserverCallback threw exception during dispatch"

    .line 14
    .line 15
    const-string v4, "AppSearchObserverManage"

    .line 16
    .line 17
    if-nez v2, :cond_53

    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_53

    .line 32
    .line 33
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Ljava/util/Map$Entry;

    .line 38
    .line 39
    new-instance v5, Landroid/app/appsearch/observer/SchemaChangeInfo;

    .line 40
    .line 41
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    check-cast v6, Ljava/lang/String;

    .line 46
    .line 47
    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v6

    .line 51
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v7

    .line 55
    check-cast v7, Ljava/lang/String;

    .line 56
    .line 57
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getDatabaseName(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    check-cast v0, Ljava/util/Set;

    .line 66
    .line 67
    invoke-direct {v5, v6, v7, v0}, Landroid/app/appsearch/observer/SchemaChangeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 68
    .line 69
    .line 70
    :try_start_45
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverCallback:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 71
    .line 72
    invoke-virtual {v0, v5}, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->onSchemaChanged(Landroid/app/appsearch/observer/SchemaChangeInfo;)V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_4a} :catch_4b

    .line 73
    .line 74
    .line 75
    goto :goto_1a

    .line 76
    :catch_4b
    move-exception v0

    .line 77
    invoke-static {v4, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 78
    .line 79
    .line 80
    invoke-static {v0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 81
    .line 82
    .line 83
    goto :goto_1a

    .line 84
    :cond_53
    check-cast p0, Landroid/util/ArrayMap;

    .line 85
    .line 86
    invoke-virtual {p0}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    if-nez v0, :cond_a9

    .line 91
    .line 92
    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    :goto_63
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 101
    .line 102
    .line 103
    move-result v0

    .line 104
    if-eqz v0, :cond_a9

    .line 105
    .line 106
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v0, Ljava/util/Map$Entry;

    .line 111
    .line 112
    new-instance v5, Landroid/app/appsearch/observer/DocumentChangeInfo;

    .line 113
    .line 114
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 119
    .line 120
    iget-object v6, v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mPackageName:Ljava/lang/String;

    .line 121
    .line 122
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 127
    .line 128
    iget-object v7, v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mDatabaseName:Ljava/lang/String;

    .line 129
    .line 130
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 135
    .line 136
    iget-object v8, v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mNamespace:Ljava/lang/String;

    .line 137
    .line 138
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 143
    .line 144
    iget-object v9, v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mSchemaName:Ljava/lang/String;

    .line 145
    .line 146
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    move-object v10, v0

    .line 151
    check-cast v10, Ljava/util/Set;

    .line 152
    .line 153
    invoke-direct/range {v5 .. v10}, Landroid/app/appsearch/observer/DocumentChangeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 154
    .line 155
    .line 156
    :try_start_9b
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverCallback:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 157
    .line 158
    invoke-virtual {v0, v5}, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->onDocumentChanged(Landroid/app/appsearch/observer/DocumentChangeInfo;)V
    :try_end_a0
    .catch Ljava/lang/RuntimeException; {:try_start_9b .. :try_end_a0} :catch_a1

    .line 159
    .line 160
    .line 161
    goto :goto_63

    .line 162
    :catch_a1
    move-exception v0

    .line 163
    invoke-static {v4, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    .line 165
    .line 166
    invoke-static {v0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 167
    .line 168
    .line 169
    goto :goto_63

    .line 170
    :cond_a9
    return-void
.end method
