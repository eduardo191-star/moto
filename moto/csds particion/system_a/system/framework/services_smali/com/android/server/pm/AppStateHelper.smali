.class public Lcom/android/server/pm/AppStateHelper;
.super Ljava/lang/Object;
.source "AppStateHelper.java"


# static fields
.field private static final ACTIVE_NETWORK_DURATION_MILLIS:J


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public static synthetic $r8$lambda$8B_hj9B1hv-457DfjQiyoDndm2U(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/util/ArraySet;Lcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/pm/AppStateHelper;->lambda$addLibraryDependency$0(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/util/ArraySet;Lcom/android/server/pm/pkg/PackageStateInternal;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 49
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/pm/AppStateHelper;->ACTIVE_NETWORK_DURATION_MILLIS:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    .line 55
    return-void
.end method

.method private addLibraryDependency(Landroid/util/ArraySet;Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 183
    .local p1, "results":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local p2, "libPackageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 185
    .local v0, "pmInternal":Landroid/content/pm/PackageManagerInternal;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 186
    .local v1, "libraryNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 187
    .local v2, "staticSharedLibraryNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 188
    .local v3, "sdkLibraryNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 189
    .local v5, "packageName":Ljava/lang/String;
    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManagerInternal;->getAndroidPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v6

    .line 190
    .local v6, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v6, :cond_2e

    .line 191
    goto :goto_1b

    .line 193
    :cond_2e
    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 194
    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v7

    .line 195
    .local v7, "libraryName":Ljava/lang/String;
    if-eqz v7, :cond_3e

    .line 196
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_3e
    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v7

    .line 199
    if-eqz v7, :cond_47

    .line 200
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    .end local v5    # "packageName":Ljava/lang/String;
    .end local v6    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v7    # "libraryName":Ljava/lang/String;
    :cond_47
    goto :goto_1b

    .line 204
    :cond_48
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 205
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 206
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 207
    return-void

    .line 210
    :cond_5b
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 211
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 212
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 214
    new-instance v4, Lcom/android/server/pm/AppStateHelper$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v3, p1}, Lcom/android/server/pm/AppStateHelper$$ExternalSyntheticLambda0;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/util/ArraySet;)V

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManagerInternal;->forEachPackageState(Ljava/util/function/Consumer;)V

    .line 226
    return-void
.end method

.method private static containsAny([Ljava/lang/String;Ljava/util/List;)Z
    .registers 8
    .param p0, "arr"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 167
    .local p1, "which":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v0, p0

    .line 168
    .local v0, "s1":I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 169
    .local v1, "s2":I
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_7
    if-ge v2, v0, :cond_23

    if-ge v3, v1, :cond_23

    .line 170
    aget-object v4, p0, v2

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    .line 171
    .local v4, "val":I
    if-nez v4, :cond_1b

    .line 172
    const/4 v5, 0x1

    return v5

    .line 173
    :cond_1b
    if-gez v4, :cond_20

    .line 174
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 176
    :cond_20
    add-int/lit8 v3, v3, 0x1

    .line 178
    .end local v4    # "val":I
    :goto_22
    goto :goto_7

    .line 179
    .end local v2    # "i":I
    .end local v3    # "j":I
    :cond_23
    const/4 v2, 0x0

    return v2
.end method

.method private getImportance(Ljava/lang/String;)I
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 69
    iget-object v0, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 70
    .local v0, "am":Landroid/app/ActivityManager;
    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method private hasActiveAudio(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 137
    invoke-direct {p0, p1}, Lcom/android/server/pm/AppStateHelper;->hasAudioFocus(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-direct {p0, p1}, Lcom/android/server/pm/AppStateHelper;->isRecordingAudio(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private hasActiveNetwork(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 233
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/AppStateHelper;->hasActiveNetwork(Ljava/util/List;I)Z

    move-result v1

    nop

    if-nez v1, :cond_12

    .line 234
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/android/server/pm/AppStateHelper;->hasActiveNetwork(Ljava/util/List;I)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_12

    :cond_10
    move v0, v1

    goto :goto_13

    :cond_12
    :goto_12
    nop

    .line 233
    :goto_13
    return v0
.end method

.method private hasActiveNetwork(Ljava/util/List;I)Z
    .registers 16
    .param p2, "networkType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 141
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Landroid/app/ActivityThread;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 142
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    iget-object v1, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/NetworkStatsManager;

    .line 143
    .local v1, "nsm":Landroid/app/usage/NetworkStatsManager;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 144
    .local v9, "endTime":J
    sget-wide v2, Lcom/android/server/pm/AppStateHelper;->ACTIVE_NETWORK_DURATION_MILLIS:J

    sub-long v11, v9, v2

    .line 145
    .local v11, "startTime":J
    const/4 v4, 0x0

    move-object v2, v1

    move v3, p2

    move-wide v5, v11

    move-wide v7, v9

    :try_start_1b
    invoke-virtual/range {v2 .. v8}, Landroid/app/usage/NetworkStatsManager;->querySummary(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats;

    move-result-object v2
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1f} :catch_58

    .line 146
    .local v2, "stats":Landroid/app/usage/NetworkStats;
    :try_start_1f
    new-instance v3, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v3}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 147
    .local v3, "bucket":Landroid/app/usage/NetworkStats$Bucket;
    :goto_24
    invoke-virtual {v2}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result v4

    if-eqz v4, :cond_5a

    .line 148
    invoke-virtual {v2, v3}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    .line 149
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getUid()I

    move-result v4

    invoke-interface {v0, v4}, Landroid/content/pm/IPackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v4

    .line 150
    .local v4, "packageName":Ljava/lang/String;
    invoke-interface {p1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3c

    .line 151
    goto :goto_24

    .line 153
    :cond_3c
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getRxPackets()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-gtz v5, :cond_4e

    invoke-virtual {v3}, Landroid/app/usage/NetworkStats$Bucket;->getTxPackets()J

    move-result-wide v5
    :try_end_4a
    .catchall {:try_start_1f .. :try_end_4a} :catchall_50

    cmp-long v5, v5, v7

    if-lez v5, :cond_4f

    :cond_4e
    goto :goto_52

    .line 156
    .end local v4    # "packageName":Ljava/lang/String;
    :cond_4f
    goto :goto_24

    .line 145
    .end local v3    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    :catchall_50
    move-exception v3

    goto :goto_5f

    .line 154
    .restart local v3    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    .restart local v4    # "packageName":Ljava/lang/String;
    :goto_52
    nop

    .line 157
    :try_start_53
    invoke-virtual {v2}, Landroid/app/usage/NetworkStats;->close()V

    .line 154
    const/4 v5, 0x1

    return v5

    .line 157
    .end local v2    # "stats":Landroid/app/usage/NetworkStats;
    .end local v3    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    .end local v4    # "packageName":Ljava/lang/String;
    :catch_58
    move-exception v2

    goto :goto_6b

    .line 147
    .restart local v2    # "stats":Landroid/app/usage/NetworkStats;
    .restart local v3    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    :cond_5a
    nop

    .line 157
    .end local v3    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    invoke-virtual {v2}, Landroid/app/usage/NetworkStats;->close()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_5e} :catch_58

    .line 158
    .end local v2    # "stats":Landroid/app/usage/NetworkStats;
    goto :goto_6b

    .line 145
    .restart local v2    # "stats":Landroid/app/usage/NetworkStats;
    :goto_5f
    if-eqz v2, :cond_69

    :try_start_61
    invoke-virtual {v2}, Landroid/app/usage/NetworkStats;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception v4

    :try_start_66
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    :goto_69
    nop

    .end local v0    # "pm":Landroid/content/pm/IPackageManager;
    .end local v1    # "nsm":Landroid/app/usage/NetworkStatsManager;
    .end local v9    # "endTime":J
    .end local v11    # "startTime":J
    .end local p0    # "this":Lcom/android/server/pm/AppStateHelper;
    .end local p1    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "networkType":I
    throw v3
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6b} :catch_58

    .line 159
    .end local v2    # "stats":Landroid/app/usage/NetworkStats;
    .restart local v0    # "pm":Landroid/content/pm/IPackageManager;
    .restart local v1    # "nsm":Landroid/app/usage/NetworkStatsManager;
    .restart local v9    # "endTime":J
    .restart local v11    # "startTime":J
    .restart local p0    # "this":Lcom/android/server/pm/AppStateHelper;
    .restart local p1    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p2    # "networkType":I
    :goto_6b
    const/4 v2, 0x0

    return v2
.end method

.method private hasAudioFocus(Ljava/lang/String;)Z
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;

    .line 77
    nop

    .line 78
    const-string v0, "audio"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 77
    invoke-static {v0}, Landroid/media/IAudioService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/IAudioService;

    move-result-object v0

    .line 80
    .local v0, "audioService":Landroid/media/IAudioService;
    :try_start_b
    invoke-interface {v0}, Landroid/media/IAudioService;->getFocusStack()Ljava/util/List;

    move-result-object v1

    .line 81
    .local v1, "focusInfos":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioFocusInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 82
    .local v2, "size":I
    if-lez v2, :cond_24

    add-int/lit8 v3, v2, -0x1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioFocusInfo;

    invoke-virtual {v3}, Landroid/media/AudioFocusInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_25

    .line 84
    .end local v1    # "focusInfos":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioFocusInfo;>;"
    .end local v2    # "size":I
    :catch_22
    move-exception v1

    goto :goto_2a

    .line 82
    .restart local v1    # "focusInfos":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioFocusInfo;>;"
    .restart local v2    # "size":I
    :cond_24
    const/4 v3, 0x0

    .line 83
    .local v3, "audioFocusPackage":Ljava/lang/String;
    :goto_25
    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_29} :catch_22

    return v4

    .line 84
    .end local v1    # "focusInfos":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioFocusInfo;>;"
    .end local v2    # "size":I
    .end local v3    # "audioFocusPackage":Ljava/lang/String;
    :goto_2a
    nop

    .line 86
    const/4 v1, 0x0

    return v1
.end method

.method private hasVoiceCall()Z
    .registers 5

    .line 93
    iget-object v0, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 95
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v1, 0x0

    :try_start_b
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v2
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_f} :catch_17

    .line 96
    .local v2, "audioMode":I
    const/4 v3, 0x2

    if-eq v2, v3, :cond_15

    const/4 v3, 0x3

    if-ne v2, v3, :cond_16

    :cond_15
    const/4 v1, 0x1

    :cond_16
    return v1

    .line 98
    .end local v2    # "audioMode":I
    :catch_17
    move-exception v2

    .line 99
    .local v2, "ignore":Ljava/lang/Exception;
    return v1
.end method

.method private isAppForeground(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 123
    invoke-direct {p0, p1}, Lcom/android/server/pm/AppStateHelper;->getImportance(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x7d

    if-gt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private static isPackageLoaded(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)Z
    .registers 3
    .param p0, "info"    # Landroid/app/ActivityManager$RunningAppProcessInfo;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 61
    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_14

    iget-object v0, p0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgDeps:[Ljava/lang/String;

    .line 62
    invoke-static {v0, p1}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 61
    :goto_15
    return v0
.end method

.method private isRecordingAudio(Ljava/lang/String;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 107
    iget-object v0, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 109
    .local v0, "am":Landroid/media/AudioManager;
    :try_start_a
    invoke-virtual {v0}, Landroid/media/AudioManager;->getActiveRecordingConfigurations()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioRecordingConfiguration;

    .line 110
    .local v2, "arc":Landroid/media/AudioRecordingConfiguration;
    invoke-virtual {v2}, Landroid/media/AudioRecordingConfiguration;->getClientPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_26} :catch_2c

    if-eqz v3, :cond_2a

    .line 111
    const/4 v1, 0x1

    return v1

    .line 110
    :cond_2a
    nop

    .line 113
    .end local v2    # "arc":Landroid/media/AudioRecordingConfiguration;
    goto :goto_12

    .line 114
    :catch_2c
    move-exception v1

    goto :goto_2f

    .line 115
    :cond_2e
    nop

    .line 116
    :goto_2f
    const/4 v1, 0x0

    return v1
.end method

.method private static synthetic lambda$addLibraryDependency$0(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/util/ArraySet;Lcom/android/server/pm/pkg/PackageStateInternal;)V
    .registers 7
    .param p0, "libraryNames"    # Ljava/util/ArrayList;
    .param p1, "staticSharedLibraryNames"    # Ljava/util/ArrayList;
    .param p2, "sdkLibraryNames"    # Ljava/util/ArrayList;
    .param p3, "results"    # Landroid/util/ArraySet;
    .param p4, "pkgState"    # Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 215
    invoke-interface {p4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    .line 216
    .local v0, "pkg":Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;
    if-nez v0, :cond_7

    .line 217
    return-void

    .line 219
    :cond_7
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getUsesLibrariesSorted()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/android/server/pm/AppStateHelper;->containsAny([Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 220
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getUsesOptionalLibrariesSorted()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/android/server/pm/AppStateHelper;->containsAny([Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 221
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getUsesStaticLibrariesSorted()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/android/server/pm/AppStateHelper;->containsAny([Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 222
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getUsesSdkLibrariesSorted()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/android/server/pm/AppStateHelper;->containsAny([Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 223
    :cond_2f
    invoke-interface {v0}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 225
    :cond_36
    return-void
.end method


# virtual methods
.method public getDependencyPackages(Ljava/util/List;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 295
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 297
    .local v0, "results":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 298
    .local v1, "am":Landroid/app/ActivityManager;
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 299
    .local v3, "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_27
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_4b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 300
    .local v5, "packageName":Ljava/lang/String;
    invoke-static {v3, v5}, Lcom/android/server/pm/AppStateHelper;->isPackageLoaded(Landroid/app/ActivityManager$RunningAppProcessInfo;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3b

    .line 301
    goto :goto_27

    .line 303
    :cond_3b
    iget-object v6, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_3f
    nop

    if-ge v8, v7, :cond_4a

    aget-object v9, v6, v8

    .line 304
    .local v9, "pkg":Ljava/lang/String;
    invoke-virtual {v0, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 303
    .end local v9    # "pkg":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    goto :goto_3f

    .line 306
    .end local v5    # "packageName":Ljava/lang/String;
    :cond_4a
    goto :goto_27

    .line 307
    .end local v3    # "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :cond_4b
    goto :goto_17

    .line 309
    :cond_4c
    const-class v2, Landroid/app/ActivityManagerInternal;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManagerInternal;

    .line 310
    .local v2, "amInternal":Landroid/app/ActivityManagerInternal;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_58
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 311
    .local v4, "packageName":Ljava/lang/String;
    invoke-virtual {v2, v4}, Landroid/app/ActivityManagerInternal;->getClientPackages(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    .line 312
    .end local v4    # "packageName":Ljava/lang/String;
    goto :goto_58

    .line 314
    :cond_6c
    invoke-direct {p0, v0, p1}, Lcom/android/server/pm/AppStateHelper;->addLibraryDependency(Landroid/util/ArraySet;Ljava/util/List;)V

    .line 316
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v3
.end method

.method public hasForegroundApp(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 254
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 255
    .local v1, "packageName":Ljava/lang/String;
    invoke-direct {p0, v1}, Lcom/android/server/pm/AppStateHelper;->isAppForeground(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 256
    const/4 v0, 0x1

    return v0

    .line 255
    :cond_18
    nop

    .line 258
    .end local v1    # "packageName":Ljava/lang/String;
    goto :goto_4

    .line 259
    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public hasInteractingApp(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 241
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 242
    .local v1, "packageName":Ljava/lang/String;
    invoke-direct {p0, v1}, Lcom/android/server/pm/AppStateHelper;->hasActiveAudio(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 243
    invoke-virtual {p0, v1}, Lcom/android/server/pm/AppStateHelper;->isAppTopVisible(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_1e

    .line 246
    .end local v1    # "packageName":Ljava/lang/String;
    :cond_1d
    goto :goto_4

    .line 244
    .restart local v1    # "packageName":Ljava/lang/String;
    :cond_1e
    :goto_1e
    const/4 v0, 0x1

    return v0

    .line 247
    .end local v1    # "packageName":Ljava/lang/String;
    :cond_20
    invoke-direct {p0, p1}, Lcom/android/server/pm/AppStateHelper;->hasActiveNetwork(Ljava/util/List;)Z

    move-result v0

    return v0
.end method

.method public hasTopVisibleApp(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 266
    .local p1, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 267
    .local v1, "packageName":Ljava/lang/String;
    invoke-virtual {p0, v1}, Lcom/android/server/pm/AppStateHelper;->isAppTopVisible(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 268
    const/4 v0, 0x1

    return v0

    .line 267
    :cond_18
    nop

    .line 270
    .end local v1    # "packageName":Ljava/lang/String;
    goto :goto_4

    .line 271
    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public isAppTopVisible(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 130
    invoke-direct {p0, p1}, Lcom/android/server/pm/AppStateHelper;->getImportance(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isInCall()Z
    .registers 5

    .line 279
    const-string v0, "debug.pm.gentle_update_test.is_in_call"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_b

    .line 281
    return v2

    .line 285
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/AppStateHelper;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 286
    .local v0, "tm":Landroid/telecom/TelecomManager;
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->isInCall()Z

    move-result v3

    if-nez v3, :cond_21

    invoke-direct {p0}, Lcom/android/server/pm/AppStateHelper;->hasVoiceCall()Z

    move-result v3

    if-eqz v3, :cond_22

    :cond_21
    move v1, v2

    :cond_22
    return v1
.end method
