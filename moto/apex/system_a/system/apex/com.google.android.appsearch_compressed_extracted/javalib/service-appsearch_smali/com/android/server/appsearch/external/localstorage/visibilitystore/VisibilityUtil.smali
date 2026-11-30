.class public abstract Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z
    .registers 8

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->doesCallerHaveSelfAccess()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x1

    .line 15
    if-eqz v0, :cond_1a

    .line 16
    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1a

    .line 24
    .line 25
    goto/16 :goto_b1

    .line 26
    .line 27
    :cond_1a
    const/4 v0, 0x0

    .line 28
    if-eqz p3, :cond_b2

    .line 29
    .line 30
    if-nez p4, :cond_21

    .line 31
    .line 32
    goto/16 :goto_b2

    .line 33
    .line 34
    :cond_21
    const-string v2, "VS#Pkg"

    .line 35
    .line 36
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-eqz p1, :cond_2b

    .line 41
    .line 42
    goto/16 :goto_b2

    .line 43
    .line 44
    :cond_2b
    check-cast p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 45
    .line 46
    iget-object p1, p3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 47
    .line 48
    check-cast p1, Landroid/util/ArrayMap;

    .line 49
    .line 50
    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    check-cast p1, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 55
    .line 56
    iget-boolean p2, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 57
    .line 58
    if-eqz p2, :cond_67

    .line 59
    .line 60
    if-nez p1, :cond_3f

    .line 61
    .line 62
    goto/16 :goto_b2

    .line 63
    .line 64
    :cond_3f
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    iget-object p3, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 69
    .line 70
    invoke-virtual {p4, p2, p3, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaVisibleToPermission(Landroid/app/appsearch/SchemaVisibilityConfig;Landroid/app/appsearch/aidl/AppSearchAttributionSource;Z)Z

    .line 71
    .line 72
    .line 73
    move-result p2

    .line 74
    if-eqz p2, :cond_4c

    .line 75
    .line 76
    goto :goto_b1

    .line 77
    :cond_4c
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibleToConfigs()Ljava/util/Set;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    :cond_54
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 86
    .line 87
    .line 88
    move-result p2

    .line 89
    if-eqz p2, :cond_b2

    .line 90
    .line 91
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p2

    .line 95
    check-cast p2, Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 96
    .line 97
    invoke-virtual {p4, p0, p2, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->checkMatchAllVisibilityConfig(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Landroid/app/appsearch/SchemaVisibilityConfig;Z)Z

    .line 98
    .line 99
    .line 100
    move-result p2

    .line 101
    if-eqz p2, :cond_54

    .line 102
    .line 103
    goto :goto_b1

    .line 104
    :cond_67
    iget-boolean p2, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mCallerHasSystemAccess:Z

    .line 105
    .line 106
    if-nez p1, :cond_6c

    .line 107
    .line 108
    return p2

    .line 109
    :cond_6c
    if-eqz p2, :cond_75

    .line 110
    .line 111
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig;->isNotDisplayedBySystem()Z

    .line 112
    .line 113
    .line 114
    move-result p2

    .line 115
    if-nez p2, :cond_75

    .line 116
    .line 117
    goto :goto_b1

    .line 118
    :cond_75
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 119
    .line 120
    .line 121
    move-result-object p2

    .line 122
    iget-object p3, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 123
    .line 124
    invoke-virtual {p3}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getUid()I

    .line 125
    .line 126
    .line 127
    move-result p3

    .line 128
    invoke-virtual {p4, p2, p3}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaVisibleToPackages(Landroid/app/appsearch/SchemaVisibilityConfig;I)Z

    .line 129
    .line 130
    .line 131
    move-result p3

    .line 132
    if-eqz p3, :cond_87

    .line 133
    .line 134
    :goto_85
    move p2, v1

    .line 135
    goto :goto_94

    .line 136
    :cond_87
    iget-object p3, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 137
    .line 138
    invoke-virtual {p4, p2, p3, v0}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaVisibleToPermission(Landroid/app/appsearch/SchemaVisibilityConfig;Landroid/app/appsearch/aidl/AppSearchAttributionSource;Z)Z

    .line 139
    .line 140
    .line 141
    move-result p3

    .line 142
    if-eqz p3, :cond_90

    .line 143
    .line 144
    goto :goto_85

    .line 145
    :cond_90
    invoke-virtual {p4, p2, p0}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaPubliclyVisibleFromPackage(Landroid/app/appsearch/SchemaVisibilityConfig;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;)Z

    .line 146
    .line 147
    .line 148
    move-result p2

    .line 149
    :goto_94
    if-eqz p2, :cond_97

    .line 150
    .line 151
    goto :goto_b1

    .line 152
    :cond_97
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibleToConfigs()Ljava/util/Set;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    :cond_9f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 161
    .line 162
    .line 163
    move-result p2

    .line 164
    if-eqz p2, :cond_b2

    .line 165
    .line 166
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object p2

    .line 170
    check-cast p2, Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 171
    .line 172
    invoke-virtual {p4, p0, p2, v0}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->checkMatchAllVisibilityConfig(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Landroid/app/appsearch/SchemaVisibilityConfig;Z)Z

    .line 173
    .line 174
    .line 175
    move-result p2

    .line 176
    if-eqz p2, :cond_9f

    .line 177
    .line 178
    :goto_b1
    return v1

    .line 179
    :cond_b2
    :goto_b2
    return v0
.end method
