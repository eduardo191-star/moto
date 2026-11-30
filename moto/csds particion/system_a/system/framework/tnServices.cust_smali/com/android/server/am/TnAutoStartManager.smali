.class public Lcom/android/server/am/TnAutoStartManager;
.super Ljava/lang/Object;
.source "TnAutoStartManager.java"

# interfaces
.implements Lcom/android/server/am/ITnAutoStartManager;


# static fields
.field private static final DEBUG:Z

.field private static final SKIP_RECV_BOOT_COMPLETE_SYSTEM_APPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUPPRESS_BLACKLIST_APPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUPPRESS_WHITELIST_APPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "TnAutoStartManager"


# instance fields
.field private final mAms:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    .line 25
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    sput-boolean v0, Lcom/android/server/am/TnAutoStartManager;->DEBUG:Z

    .line 29
    const-string v18, "com.mediatek.batterywarning"

    const-string v19, "com.mediatek.engineermode"

    const-string v1, "com.google.android.apps.docs"

    const-string v2, "com.google.android.apps.maps"

    const-string v3, "com.google.android.apps.nbu.files"

    const-string v4, "com.google.android.apps.safetyhub"

    const-string v5, "com.google.android.apps.turbo"

    const-string v6, "com.google.android.apps.wallpaper"

    const-string v7, "com.google.android.apps.youtube.music"

    const-string v8, "com.google.android.apps.tachyon"

    const-string v9, "com.google.android.dialer"

    const-string v10, "com.google.android.calendar"

    const-string v11, "com.google.android.contacts"

    const-string v12, "com.google.android.deskclock"

    const-string v13, "com.google.android.youtube"

    const-string v14, "com.google.android.inputmethod.latin"

    const-string v15, "com.google.android.tts"

    const-string v16, "com.facebook.appmanager"

    const-string v17, "com.facebook.services"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/TnAutoStartManager;->SKIP_RECV_BOOT_COMPLETE_SYSTEM_APPS:Ljava/util/List;

    .line 51
    const-string v0, "com.ss.android.ugc.aweme"

    const-string v1, "com.xunmeng.pinduoduo"

    const-string v2, "com.tencent.android.qqdownloader"

    const-string v3, "com.apkpure.aegon"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/TnAutoStartManager;->SUPPRESS_BLACKLIST_APPS:Ljava/util/List;

    .line 58
    const-string v0, "pe.com.claro.sva.clarostore.presentation"

    const-string v1, "pe.com.claro.sva.etrack.presentation"

    const-string v2, "android.app.stubs"

    const-string v3, "com.android.app1"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/am/TnAutoStartManager;->SUPPRESS_WHITELIST_APPS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/am/ActivityManagerService;)V
    .registers 4
    .param p1, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/android/server/am/TnAutoStartManager;->mAms:Lcom/android/server/am/ActivityManagerService;

    .line 67
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    if-eqz v0, :cond_10

    .line 68
    const-string v0, "TnAutoStartManager"

    const-string v1, "auto start manager enabled!!!"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_10
    return-void
.end method

.method private isCtsRunning(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 200
    if-nez p1, :cond_4

    .line 201
    const/4 v0, 0x0

    return v0

    .line 204
    :cond_4
    const-string v0, "\\."

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 205
    .local v0, "pkgSplit":[Ljava/lang/String;
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "cts"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private isDefaultAllowStart(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;

    .line 165
    const/4 v0, 0x0

    .line 166
    .local v0, "result":Z
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInBlackList(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 167
    const/4 v0, 0x0

    goto :goto_22

    .line 168
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/am/TnAutoStartManager;->isSystemApp(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInWhiteList(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isCtsRunning(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 169
    :cond_21
    const/4 v0, 0x1

    .line 172
    :cond_22
    :goto_22
    return v0
.end method

.method private isInBlackList(Ljava/lang/String;)Z
    .registers 3
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 184
    if-nez p1, :cond_4

    .line 185
    const/4 v0, 0x0

    return v0

    .line 188
    :cond_4
    sget-object v0, Lcom/android/server/am/TnAutoStartManager;->SUPPRESS_BLACKLIST_APPS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isInLruProcessLocked(I)Z
    .registers 3
    .param p1, "uid"    # I

    .line 176
    iget-object v0, p0, Lcom/android/server/am/TnAutoStartManager;->mAms:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v0, v0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0, p1}, Lcom/android/server/am/ActiveUids;->get(I)Lcom/android/server/am/UidRecord;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private isInWhiteList(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 192
    if-nez p1, :cond_4

    .line 193
    const/4 v0, 0x0

    return v0

    .line 196
    :cond_4
    sget-object v0, Lcom/android/server/am/TnAutoStartManager;->SUPPRESS_WHITELIST_APPS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isRootOrShell(I)Z
    .registers 3
    .param p1, "uid"    # I

    .line 215
    if-eqz p1, :cond_9

    const/16 v0, 0x7d0

    if-ne p1, v0, :cond_7

    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_a

    :cond_9
    :goto_9
    const/4 v0, 0x1

    :goto_a
    return v0
.end method

.method private isSystemApp(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;

    .line 209
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v0

    if-nez v0, :cond_19

    .line 210
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->isUpdatedSystemApp()Z

    move-result v0

    if-nez v0, :cond_19

    iget v0, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 211
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v0, 0x1

    .line 209
    :goto_1a
    return v0
.end method

.method private updateSuppressRecord()V
    .registers 1

    .line 181
    return-void
.end method


# virtual methods
.method public suppressStartFromBroadcast(Ljava/lang/String;IILandroid/content/Intent;Landroid/content/pm/ResolveInfo;)Z
    .registers 10
    .param p1, "callerPackage"    # Ljava/lang/String;
    .param p2, "callingPid"    # I
    .param p3, "callingUid"    # I
    .param p4, "intent"    # Landroid/content/Intent;
    .param p5, "info"    # Landroid/content/pm/ResolveInfo;

    .line 74
    const/4 v0, 0x0

    .line 76
    .local v0, "suppress":Z
    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    const-string v2, "TnAutoStartManager"

    if-nez v1, :cond_d

    .line 77
    const-string v1, "auto start manager disabled!!!"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    return v0

    .line 81
    :cond_d
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 82
    iget-object v1, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isDefaultAllowStart(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    if-nez v1, :cond_24

    .line 83
    const/4 v0, 0x1

    .line 86
    :cond_24
    if-nez v0, :cond_4b

    sget-object v1, Lcom/android/server/am/TnAutoStartManager;->SKIP_RECV_BOOT_COMPLETE_SYSTEM_APPS:Ljava/util/List;

    iget-object v3, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 87
    const/4 v0, 0x1

    goto :goto_4b

    .line 90
    :cond_34
    iget-object v1, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInBlackList(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4b

    iget-object v1, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 91
    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInLruProcessLocked(I)Z

    move-result v1

    if-nez v1, :cond_4b

    .line 92
    const/4 v0, 0x1

    .line 96
    :cond_4b
    :goto_4b
    if-eqz v0, :cond_54

    invoke-direct {p0, p3}, Lcom/android/server/am/TnAutoStartManager;->isRootOrShell(I)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 97
    const/4 v0, 0x0

    .line 100
    :cond_54
    if-eqz v0, :cond_b5

    .line 101
    sget-boolean v1, Lcom/android/server/am/TnAutoStartManager;->DEBUG:Z

    if-eqz v1, :cond_b2

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Suppress broadcast "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " to ComponentInfo{"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "} start from caller {pkg="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " pid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " uid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :cond_b2
    invoke-direct {p0}, Lcom/android/server/am/TnAutoStartManager;->updateSuppressRecord()V

    .line 109
    :cond_b5
    return v0
.end method

.method public suppressStartFromProvider(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;ILandroid/content/pm/ProviderInfo;)Z
    .registers 9
    .param p1, "callerApp"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingUid"    # I
    .param p4, "cpi"    # Landroid/content/pm/ProviderInfo;

    .line 139
    const/4 v0, 0x0

    .line 141
    .local v0, "suppress":Z
    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    const-string v2, "TnAutoStartManager"

    if-nez v1, :cond_d

    .line 142
    const-string v1, "auto start manager disabled!!!"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    return v0

    .line 146
    :cond_d
    if-eqz p1, :cond_14

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_15

    :cond_14
    move-object v1, p2

    :goto_15
    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInBlackList(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p4, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 147
    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInLruProcessLocked(I)Z

    move-result v1

    if-nez v1, :cond_26

    .line 148
    const/4 v0, 0x1

    .line 151
    :cond_26
    if-eqz v0, :cond_82

    .line 152
    sget-boolean v1, Lcom/android/server/am/TnAutoStartManager;->DEBUG:Z

    if-eqz v1, :cond_7f

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Suppress provider ContentProviderInfo{pkg="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p4, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " className="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p4, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " auth="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p4, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "} start from caller Process{proc="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 155
    if-eqz p1, :cond_60

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    goto :goto_64

    :cond_60
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_64
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " pkg="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 153
    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_7f
    invoke-direct {p0}, Lcom/android/server/am/TnAutoStartManager;->updateSuppressRecord()V

    .line 161
    :cond_82
    return v0
.end method

.method public suppressStartFromStartService(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;IILcom/android/server/am/ServiceRecord;Landroid/content/Intent;)Z
    .registers 11
    .param p1, "callerApp"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingPid"    # I
    .param p4, "callingUid"    # I
    .param p5, "r"    # Lcom/android/server/am/ServiceRecord;
    .param p6, "service"    # Landroid/content/Intent;

    .line 115
    const/4 v0, 0x0

    .line 117
    .local v0, "suppress":Z
    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    const-string v2, "TnAutoStartManager"

    if-nez v1, :cond_d

    .line 118
    const-string v1, "auto start manager disabled!!!"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    return v0

    .line 122
    :cond_d
    if-eqz p1, :cond_14

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_15

    :cond_14
    move-object v1, p2

    :goto_15
    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInBlackList(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p5, Lcom/android/server/am/ServiceRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 123
    invoke-direct {p0, v1}, Lcom/android/server/am/TnAutoStartManager;->isInLruProcessLocked(I)Z

    move-result v1

    if-nez v1, :cond_26

    .line 124
    const/4 v0, 0x1

    .line 127
    :cond_26
    if-eqz v0, :cond_67

    .line 128
    sget-boolean v1, Lcom/android/server/am/TnAutoStartManager;->DEBUG:Z

    if-eqz v1, :cond_67

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Suppress service "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p5, Lcom/android/server/am/ServiceRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " start from caller Process{proc="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 130
    if-eqz p1, :cond_48

    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    goto :goto_4c

    :cond_48
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_4c
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " pkg="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :cond_67
    return v0
.end method
