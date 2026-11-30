.class public Lcom/android/ecm/EnhancedConfirmationService;
.super Lcom/android/server/SystemService;
.source "EnhancedConfirmationService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/ecm/EnhancedConfirmationService$Stub;,
        Lcom/android/ecm/EnhancedConfirmationService$CallTracker;
    }
.end annotation


# static fields
.field private static final CALL_TYPE_EMERGENCY:I = 0x2

.field private static final CALL_TYPE_TRUSTED:I = 0x1

.field private static final CALL_TYPE_UNTRUSTED:I = 0x0

.field private static final EXEMPT_ALL_SETTINGS:Ljava/lang/String; = "*"

.field private static final EXEMPT_SETTINGS_RESOURCE_NAME:Ljava/lang/String; = "config_enhancedConfirmationModeExemptSettings"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field final mPerPackageProtectedSettings:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTrustedInstallerCertDigests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation
.end field

.field private mTrustedPackageCertDigests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation
.end field

.field final mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserAccessibilityManagers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/accessibility/AccessibilityManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Pd6_Y9JRzosIgvWubjTj38n6aIc(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 181
    new-instance p0, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallTracker(Lcom/android/ecm/EnhancedConfirmationService;)Lcom/android/ecm/EnhancedConfirmationService$CallTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTrustedInstallerCertDigests(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mTrustedInstallerCertDigests:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTrustedPackageCertDigests(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mTrustedPackageCertDigests:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserAccessibilityManagers(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUserAccessibilityManagers:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/ecm/EnhancedConfirmationService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 102
    const-class v0, Lcom/android/ecm/EnhancedConfirmationService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/ecm/EnhancedConfirmationService;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 140
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 118
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    .line 123
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    .line 150
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUserAccessibilityManagers:Ljava/util/Map;

    .line 141
    new-instance p1, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;

    invoke-direct {p1, p0}, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;-><init>(Lcom/android/ecm/EnhancedConfirmationService;)V

    const-class p0, Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    invoke-static {p0, p1}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method private assertNotMainThread()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 275
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p0, v0, :cond_b

    return-void

    .line 276
    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Ecm WorkerThread method called on main thread"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static getPackageUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 271
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;I)I

    move-result p0

    return p0
.end method

.method private toTrustedPackageMap(Ljava/util/Set;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/content/pm/SignedPackage;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 174
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 175
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/SignedPackage;

    .line 176
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->appFunctionAccessApiEnabled()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Landroid/content/pm/SignedPackage;->hasCertificateDigest()Z

    move-result v1

    if-nez v1, :cond_22

    goto :goto_9

    .line 181
    :cond_22
    invoke-virtual {v0}, Landroid/content/pm/SignedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/ecm/EnhancedConfirmationService$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/ecm/EnhancedConfirmationService$$ExternalSyntheticLambda0;-><init>()V

    .line 180
    invoke-virtual {p0, v1, v2}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 182
    invoke-virtual {v0}, Landroid/content/pm/SignedPackage;->getCertificateDigest()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_39
    return-object p0
.end method


# virtual methods
.method addOngoingCall(Landroid/telecom/Call;)V
    .registers 2

    .line 246
    invoke-direct {p0}, Lcom/android/ecm/EnhancedConfirmationService;->assertNotMainThread()V

    .line 247
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    if-eqz p0, :cond_a

    .line 248
    invoke-virtual {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->addCall(Landroid/telecom/Call;)V

    :cond_a
    return-void
.end method

.method clearOngoingCalls()V
    .registers 1

    .line 262
    invoke-direct {p0}, Lcom/android/ecm/EnhancedConfirmationService;->assertNotMainThread()V

    .line 264
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    if-eqz p0, :cond_a

    .line 265
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->endAllCalls()V

    :cond_a
    return-void
.end method

.method initSettings(Landroid/content/Context;)V
    .registers 5

    .line 193
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.SEND_SMS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.RECEIVE_SMS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 195
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.READ_SMS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 196
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.RECEIVE_MMS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 197
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.RECEIVE_WAP_PUSH"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 198
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.READ_CELL_BROADCASTS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission-group.SMS"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 201
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android.permission.BIND_DEVICE_ADMIN"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v1, "android:bind_accessibility_service"

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 204
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android:access_notifications"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 205
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android:system_alert_window"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 206
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android:get_usage_stats"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 207
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android:loader_usage_stats"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 209
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android.app.role.DIALER"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 210
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    const-string v2, "android.app.role.SMS"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 212
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallPackageInstallBlockingEnabled()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 214
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    const-string v2, "android:request_install_packages"

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 216
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_7b
    invoke-virtual {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService;->loadPackageExemptSettings(Landroid/content/Context;)V

    return-void
.end method

.method loadPackageExemptSettings(Landroid/content/Context;)V
    .registers 6

    .line 225
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "array"

    const-string v2, "android"

    const-string v3, "config_enhancedConfirmationModeExemptSettings"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_3f

    .line 232
    :cond_11
    :try_start_11
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 233
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 234
    const-string v1, "*"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_33
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_11 .. :try_end_33} :catch_40

    .line 238
    iget-object v2, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    if-eqz v1, :cond_3b

    .line 235
    :try_start_37
    invoke-virtual {v2}, Landroid/util/ArraySet;->clear()V

    return-void

    .line 238
    :cond_3b
    invoke-virtual {v2, v0}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z
    :try_end_3e
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_37 .. :try_end_3e} :catch_40

    goto :goto_21

    :cond_3f
    :goto_3f
    return-void

    :catch_40
    move-exception p0

    .line 241
    sget-object p1, Lcom/android/ecm/EnhancedConfirmationService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Cannot get resource: config_enhancedConfirmationModeExemptSettings"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStart()V
    .registers 4

    .line 156
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 157
    const-class v1, Landroid/os/SystemConfigManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/SystemConfigManager;

    .line 160
    invoke-virtual {v1}, Landroid/os/SystemConfigManager;->getEnhancedConfirmationTrustedPackages()Ljava/util/Set;

    move-result-object v2

    .line 159
    invoke-direct {p0, v2}, Lcom/android/ecm/EnhancedConfirmationService;->toTrustedPackageMap(Ljava/util/Set;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/android/ecm/EnhancedConfirmationService;->mTrustedPackageCertDigests:Ljava/util/Map;

    .line 162
    invoke-virtual {v1}, Landroid/os/SystemConfigManager;->getEnhancedConfirmationTrustedInstallers()Ljava/util/Set;

    move-result-object v1

    .line 161
    invoke-direct {p0, v1}, Lcom/android/ecm/EnhancedConfirmationService;->toTrustedPackageMap(Ljava/util/Set;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService;->mTrustedInstallerCertDigests:Ljava/util/Map;

    .line 163
    invoke-virtual {p0, v0}, Lcom/android/ecm/EnhancedConfirmationService;->initSettings(Landroid/content/Context;)V

    .line 165
    new-instance v0, Lcom/android/ecm/EnhancedConfirmationService$Stub;

    invoke-direct {v0, p0}, Lcom/android/ecm/EnhancedConfirmationService$Stub;-><init>(Lcom/android/ecm/EnhancedConfirmationService;)V

    const-string v1, "ecm_enhanced_confirmation"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 167
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallPackageInstallBlockingEnabled()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 168
    new-instance v0, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;-><init>(Lcom/android/ecm/EnhancedConfirmationService;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    .line 170
    :cond_3e
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mPackageManager:Landroid/content/pm/PackageManager;

    return-void
.end method

.method removeOngoingCall(Ljava/lang/String;)V
    .registers 2

    .line 254
    invoke-direct {p0}, Lcom/android/ecm/EnhancedConfirmationService;->assertNotMainThread()V

    .line 255
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mCallTracker:Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    if-eqz p0, :cond_a

    .line 256
    invoke-virtual {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->endCall(Ljava/lang/String;)V

    :cond_a
    return-void
.end method
