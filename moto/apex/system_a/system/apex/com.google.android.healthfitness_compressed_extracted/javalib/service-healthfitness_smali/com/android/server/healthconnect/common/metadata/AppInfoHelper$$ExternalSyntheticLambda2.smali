.class public final synthetic Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public synthetic f$1:Ljava/util/Set;

.field public synthetic f$2:Ljava/util/Map;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/Map;

    .line 6
    .line 7
    check-cast p1, Ljava/lang/String;

    .line 8
    .line 9
    const-string v2, "AppInfo for the current package: "

    .line 10
    .line 11
    monitor-enter v0

    .line 12
    :try_start_b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    check-cast v3, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 21
    .line 22
    if-nez v3, :cond_31

    .line 23
    .line 24
    const-string p0, "HealthConnectAppInfoHelper"

    .line 25
    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string p1, " does not exist. Hence recordTypesUsed is not getting updated."

    .line 35
    .line 36
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_2f

    .line 44
    .line 45
    .line 46
    monitor-exit v0

    .line 47
    return-void

    .line 48
    :catchall_2f
    move-exception p0

    .line 49
    goto :goto_8a

    .line 50
    :cond_31
    :try_start_31
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    if-eqz v2, :cond_88

    .line 55
    .line 56
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    if-eqz v2, :cond_42

    .line 65
    .line 66
    goto :goto_88

    .line 67
    :cond_42
    new-instance v2, Ljava/util/HashSet;

    .line 68
    .line 69
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 74
    .line 75
    .line 76
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    :cond_4f
    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    if-eqz v4, :cond_70

    .line 85
    .line 86
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    check-cast v4, Ljava/lang/Integer;

    .line 91
    .line 92
    new-instance v5, Ljava/util/HashSet;

    .line 93
    .line 94
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-interface {p0, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    check-cast v5, Ljava/util/Set;

    .line 102
    .line 103
    invoke-interface {v5, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    if-nez v5, :cond_4f

    .line 108
    .line 109
    invoke-interface {v2, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    goto :goto_4f

    .line 113
    :cond_70
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-interface {v2, p0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result p0
    :try_end_78
    .catchall {:try_start_31 .. :try_end_78} :catchall_2f

    .line 121
    if-eqz p0, :cond_7c

    .line 122
    .line 123
    monitor-exit v0

    .line 124
    return-void

    .line 125
    :cond_7c
    :try_start_7c
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 126
    .line 127
    .line 128
    move-result p0

    .line 129
    if-eqz p0, :cond_83

    .line 130
    .line 131
    const/4 v2, 0x0

    .line 132
    :cond_83
    invoke-virtual {v0, p1, v3, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateAppInfoRecordTypesUsedSync(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;Ljava/util/Set;)V
    :try_end_86
    .catchall {:try_start_7c .. :try_end_86} :catchall_2f

    .line 133
    .line 134
    .line 135
    monitor-exit v0

    .line 136
    return-void

    .line 137
    :cond_88
    :goto_88
    monitor-exit v0

    .line 138
    return-void

    .line 139
    :goto_8a
    :try_start_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_2f

    .line 140
    throw p0
.end method
