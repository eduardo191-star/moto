.class public final Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final ONBOARDING_STATE_PREFERENCE_KEY_PREFIX:Ljava/lang/String; = "onboarding_state_"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mContext:Landroid/content/Context;

.field public mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mStateChangedListeners:Ljava/util/Set;

.field public mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public mUserHandle:Landroid/os/UserHandle;


# virtual methods
.method public getOnboardingState()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 8
    .line 9
    .line 10
    :try_start_9
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 11
    .line 12
    new-instance v1, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string v2, "onboarding_state_"

    .line 15
    .line 16
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 20
    .line 21
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0
    :try_end_23
    .catchall {:try_start_9 .. :try_end_23} :catchall_3e

    .line 36
    if-nez v0, :cond_30

    .line 37
    .line 38
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x2

    .line 48
    return p0

    .line 49
    :cond_30
    :try_start_30
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    move-result v0
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_3e

    .line 53
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 60
    .line 61
    .line 62
    return v0

    .line 63
    :catchall_3e
    move-exception v0

    .line 64
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 65
    .line 66
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 71
    .line 72
    .line 73
    throw v0
.end method

.method public final updateAndGetOnboardingState(Z)I
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesCompatibleWithHealthConnect(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    new-instance v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;

    .line 19
    .line 20
    const/4 v2, 0x2

    .line 21
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 22
    .line 23
    .line 24
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 25
    .line 26
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 27
    .line 28
    .line 29
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    new-instance v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;

    .line 34
    .line 35
    const/4 v3, 0x3

    .line 36
    invoke-direct {v1, v3}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    const/4 v3, 0x0

    .line 57
    const/4 v4, 0x1

    .line 58
    if-eqz v1, :cond_3d

    .line 59
    .line 60
    :cond_3b
    :goto_3b
    move p1, v2

    .line 61
    goto :goto_a8

    .line 62
    :cond_3d
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    new-instance v5, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;

    .line 67
    .line 68
    invoke-direct {v5, v3}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 69
    .line 70
    .line 71
    iput-object p0, v5, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 72
    .line 73
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 74
    .line 75
    .line 76
    invoke-interface {v1, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 85
    .line 86
    .line 87
    move-result v5

    .line 88
    if-eqz v5, :cond_5a

    .line 89
    .line 90
    goto :goto_3b

    .line 91
    :cond_5a
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    sub-int/2addr v0, v5

    .line 100
    int-to-long v5, v0

    .line 101
    const-wide/16 v7, 0x2

    .line 102
    .line 103
    cmp-long v0, v5, v7

    .line 104
    .line 105
    if-ltz v0, :cond_6b

    .line 106
    .line 107
    goto :goto_3b

    .line 108
    :cond_6b
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    new-instance v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;

    .line 113
    .line 114
    invoke-direct {v1, v4}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 115
    .line 116
    .line 117
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 118
    .line 119
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 120
    .line 121
    .line 122
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    new-instance v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda2;

    .line 127
    .line 128
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 129
    .line 130
    .line 131
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 132
    .line 133
    iput-boolean p1, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda2;->f$1:Z

    .line 134
    .line 135
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 136
    .line 137
    .line 138
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-interface {p1}, Ljava/util/stream/Stream;->count()J

    .line 143
    .line 144
    .line 145
    move-result-wide v0

    .line 146
    const-wide/16 v9, 0x0

    .line 147
    .line 148
    cmp-long p1, v5, v9

    .line 149
    .line 150
    if-nez p1, :cond_9d

    .line 151
    .line 152
    cmp-long p1, v0, v7

    .line 153
    .line 154
    if-ltz p1, :cond_9d

    .line 155
    .line 156
    move p1, v3

    .line 157
    goto :goto_a8

    .line 158
    :cond_9d
    const-wide/16 v7, 0x1

    .line 159
    .line 160
    cmp-long p1, v5, v7

    .line 161
    .line 162
    if-nez p1, :cond_3b

    .line 163
    .line 164
    cmp-long p1, v0, v7

    .line 165
    .line 166
    if-ltz p1, :cond_3b

    .line 167
    .line 168
    move p1, v4

    .line 169
    :goto_a8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->getOnboardingState()I

    .line 170
    .line 171
    .line 172
    move-result v0

    .line 173
    if-ne p1, v0, :cond_af

    .line 174
    .line 175
    goto :goto_f9

    .line 176
    :cond_af
    if-eqz p1, :cond_bc

    .line 177
    .line 178
    if-eq p1, v4, :cond_bc

    .line 179
    .line 180
    if-ne p1, v2, :cond_b6

    .line 181
    .line 182
    goto :goto_bc

    .line 183
    :cond_b6
    const-string p0, "Cannot update onboarding state. Unknown state: "

    .line 184
    .line 185
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 186
    .line 187
    .line 188
    return v3

    .line 189
    :cond_bc
    :goto_bc
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 190
    .line 191
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 196
    .line 197
    .line 198
    :try_start_c5
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 199
    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    .line 201
    .line 202
    const-string v2, "onboarding_state_"

    .line 203
    .line 204
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 208
    .line 209
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 210
    .line 211
    .line 212
    move-result v2

    .line 213
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e2
    .catchall {:try_start_c5 .. :try_end_e2} :catchall_107

    .line 225
    .line 226
    .line 227
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 228
    .line 229
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 234
    .line 235
    .line 236
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStateChangedListeners:Ljava/util/Set;

    .line 237
    .line 238
    check-cast p0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 239
    .line 240
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 241
    .line 242
    .line 243
    move-result-object p0

    .line 244
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 245
    .line 246
    .line 247
    move-result v0

    .line 248
    if-nez v0, :cond_fa

    .line 249
    .line 250
    :goto_f9
    return p1

    .line 251
    :cond_fa
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object p0

    .line 255
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 256
    .line 257
    .line 258
    new-instance p0, Ljava/lang/ClassCastException;

    .line 259
    .line 260
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 261
    .line 262
    .line 263
    throw p0

    .line 264
    :catchall_107
    move-exception p1

    .line 265
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 266
    .line 267
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 272
    .line 273
    .line 274
    throw p1
.end method
