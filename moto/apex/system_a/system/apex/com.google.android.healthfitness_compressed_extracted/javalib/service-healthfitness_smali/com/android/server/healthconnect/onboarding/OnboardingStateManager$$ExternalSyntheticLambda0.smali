.class public final synthetic Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_10a

    .line 8
    .line 9
    .line 10
    check-cast p0, Landroid/content/pm/PackageInfo;

    .line 11
    .line 12
    check-cast p1, Landroid/health/connect/accesslog/AccessLog;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/health/connect/accesslog/AccessLog;->getPackageName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0

    .line 25
    :pswitch_18
    check-cast p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 26
    .line 27
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 28
    .line 29
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    if-eqz p1, :cond_3d

    .line 35
    .line 36
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 37
    .line 38
    if-nez v0, :cond_28

    .line 39
    .line 40
    goto :goto_3d

    .line 41
    :cond_28
    move v0, v1

    .line 42
    :goto_29
    iget-object v3, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 43
    .line 44
    array-length v4, v3

    .line 45
    if-ge v0, v4, :cond_3d

    .line 46
    .line 47
    aget-object v3, v3, v0

    .line 48
    .line 49
    iget-object v4, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 50
    .line 51
    invoke-virtual {v4, v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isFitnessPermission(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_3a

    .line 56
    .line 57
    move v1, v2

    .line 58
    goto :goto_3d

    .line 59
    :cond_3a
    add-int/lit8 v0, v0, 0x1

    .line 60
    .line 61
    goto :goto_29

    .line 62
    :cond_3d
    :goto_3d
    return v1

    .line 63
    :pswitch_3e
    check-cast p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 64
    .line 65
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 66
    .line 67
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 68
    .line 69
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 70
    .line 71
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 72
    .line 73
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mContext:Landroid/content/Context;

    .line 74
    .line 75
    invoke-virtual {v0, p1, v1, p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->hasNonUserSensitiveHealthPermission(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    xor-int/2addr p0, v2

    .line 80
    return p0

    .line 81
    :pswitch_50
    check-cast p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 82
    .line 83
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 84
    .line 85
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 86
    .line 87
    iget-object v3, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 88
    .line 89
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    if-eqz p1, :cond_95

    .line 93
    .line 94
    iget-object v4, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 95
    .line 96
    if-nez v4, :cond_62

    .line 97
    .line 98
    goto :goto_95

    .line 99
    :cond_62
    move v4, v1

    .line 100
    :goto_63
    iget-object v5, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 101
    .line 102
    array-length v6, v5

    .line 103
    if-ge v4, v6, :cond_95

    .line 104
    .line 105
    aget-object v5, v5, v4

    .line 106
    .line 107
    iget-object v6, v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 108
    .line 109
    invoke-virtual {v6, v5}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isFitnessPermission(Ljava/lang/String;)Z

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    if-eqz v6, :cond_92

    .line 114
    .line 115
    iget-object v6, v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 116
    .line 117
    iget-object v7, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 118
    .line 119
    invoke-virtual {v6, v5, v7}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    move-result v6

    .line 123
    const/4 v7, -0x1

    .line 124
    if-ne v6, v7, :cond_7f

    .line 125
    .line 126
    move v6, v2

    .line 127
    goto :goto_80

    .line 128
    :cond_7f
    move v6, v1

    .line 129
    :goto_80
    iget-object v7, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 130
    .line 131
    invoke-virtual {v0, v7, v5, v3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 132
    .line 133
    .line 134
    move-result v5

    .line 135
    if-eqz v6, :cond_92

    .line 136
    .line 137
    and-int/lit8 v6, v5, 0x1

    .line 138
    .line 139
    if-nez v6, :cond_90

    .line 140
    .line 141
    and-int/lit8 v5, v5, 0x2

    .line 142
    .line 143
    if-eqz v5, :cond_92

    .line 144
    .line 145
    :cond_90
    :goto_90
    move v1, v2

    .line 146
    goto :goto_de

    .line 147
    :cond_92
    add-int/lit8 v4, v4, 0x1

    .line 148
    .line 149
    goto :goto_63

    .line 150
    :cond_95
    :goto_95
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 151
    .line 152
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    iget-object v3, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 157
    .line 158
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    check-cast v0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 163
    .line 164
    if-nez v0, :cond_a6

    .line 165
    .line 166
    goto :goto_de

    .line 167
    :cond_a6
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    if-eqz v0, :cond_b4

    .line 172
    .line 173
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    if-nez v0, :cond_b4

    .line 178
    .line 179
    move v0, v2

    .line 180
    goto :goto_b5

    .line 181
    :cond_b4
    move v0, v1

    .line 182
    :goto_b5
    iget-object v3, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 183
    .line 184
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 185
    .line 186
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->queryAccessLogs(Landroid/os/UserHandle;)Ljava/util/List;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    new-instance v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda5;

    .line 195
    .line 196
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 197
    .line 198
    .line 199
    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    new-instance v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;

    .line 204
    .line 205
    const/4 v4, 0x4

    .line 206
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 207
    .line 208
    .line 209
    iput-object p1, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 210
    .line 211
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 212
    .line 213
    .line 214
    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    .line 215
    .line 216
    .line 217
    move-result p0

    .line 218
    if-nez v0, :cond_90

    .line 219
    .line 220
    if-eqz p0, :cond_de

    .line 221
    .line 222
    goto :goto_90

    .line 223
    :cond_de
    :goto_de
    xor-int/lit8 p0, v1, 0x1

    .line 224
    .line 225
    return p0

    .line 226
    :pswitch_e1
    check-cast p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 227
    .line 228
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 229
    .line 230
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 231
    .line 232
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 233
    .line 234
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getGrantedHealthPermissions(Landroid/content/Context;Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 235
    .line 236
    .line 237
    move-result-object p1

    .line 238
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 239
    .line 240
    .line 241
    move-result-object p1

    .line 242
    :cond_f1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-eqz v0, :cond_106

    .line 247
    .line 248
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    check-cast v0, Ljava/lang/String;

    .line 253
    .line 254
    iget-object v3, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 255
    .line 256
    invoke-virtual {v3, v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isFitnessPermission(Ljava/lang/String;)Z

    .line 257
    .line 258
    .line 259
    move-result v0

    .line 260
    if-eqz v0, :cond_f1

    .line 261
    .line 262
    move v1, v2

    .line 263
    :cond_106
    xor-int/lit8 p0, v1, 0x1

    .line 264
    .line 265
    return p0

    .line 266
    nop

    .line 267
    :pswitch_data_10a
    .packed-switch 0x0
        :pswitch_e1
        :pswitch_50
        :pswitch_3e
        :pswitch_18
    .end packed-switch
.end method
