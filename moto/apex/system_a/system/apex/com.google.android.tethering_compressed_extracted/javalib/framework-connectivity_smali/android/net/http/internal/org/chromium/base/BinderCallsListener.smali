.class public Landroid/net/http/internal/org/chromium/base/BinderCallsListener;
.super Ljava/lang/Object;
.source "BinderCallsListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist EMPTY_INTERFACE:Ljava/lang/String; = "EMPTY_INTERFACE"

.field private static final blacklist LONG_BINDER_CALL_LIMIT_MILLIS:J = 0x2L

.field private static final blacklist NON_ANDROID_INTERFACE:Ljava/lang/String; = "NON_ANDROID_INTERFACE"

.field private static final blacklist NULL_INTERFACE:Ljava/lang/String; = "NULL_INTERFACE"

.field private static final blacklist PROXY_TRANSACT_LISTENER_CLASS_NAME:Ljava/lang/String; = "android.os.Binder$ProxyTransactListener"

.field private static final blacklist TAG:Ljava/lang/String; = "BinderCallsListener"

.field private static final blacklist UNKNOWN_INTERFACE:Ljava/lang/String; = "UNKNOWN_INTERFACE"

.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

.field private static final blacklist sSlowBinderCallAllowList:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mImplementation:Ljava/lang/Object;

.field private blacklist mInstalled:Z

.field private blacklist mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsSlowBinderCallAllowList()Ljava/util/HashSet;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sSlowBinderCallAllowList:Ljava/util/HashSet;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 69

    .line 34
    nop

    .line 47
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sSlowBinderCallAllowList:Ljava/util/HashSet;

    .line 51
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sSlowBinderCallAllowList:Ljava/util/HashSet;

    const-string v67, "android.media.session.ISessionManager"

    const-string v68, "android.media.IMediaRouterService"

    const-string v1, "android.app.IActivityTaskManager"

    const-string v2, "android.content.pm.IPackageManager"

    const-string v3, "android.view.IWindowSession"

    const-string v4, "android.app.IUiModeManager"

    const-string v5, "android.content.pm.IShortcutService"

    const-string v6, "android.app.IActivityManager"

    const-string v7, "android.os.IServiceManager"

    const-string v8, "android.os.IPowerManager"

    const-string v9, "android.content.IContentProvider"

    const-string v10, "android.view.accessibility.IAccessibilityInteractionConnectionCallback"

    const-string v11, "android.view.accessibility.IAccessibilityManager"

    const-string v12, "android.view.contentcapture.IContentCaptureManager"

    const-string v13, "android.os.IUserManager"

    const-string v14, "android.hardware.devicestate.IDeviceStateManager"

    const-string v15, "com.android.internal.telephony.ISub"

    const-string v16, "com.android.internal.app.IAppOpsService"

    const-string v17, "com.android.internal.app.IBatteryStats"

    const-string v18, "android.view.IGraphicsStats"

    const-string v19, "android.app.job.IJobCallback"

    const-string v20, "android.app.trust.ITrustManager"

    const-string v21, "android.media.IAudioService"

    const-string v22, "com.android.internal.inputmethod.IImeTracker"

    const-string v23, "com.android.internal.inputmethod.IInputMethodSession"

    const-string v24, "com.android.internal.app.IVoiceInteractionManagerService"

    const-string v25, "com.android.internal.textservice.ITextServicesManager"

    const-string v26, "com.android.internal.telephony.ITelephony"

    const-string v27, "com.android.internal.infra.IAndroidFuture"

    const-string v28, "com.android.internal.textservice.ISpellCheckerSession"

    const-string v29, "com.android.internal.telecom.ITelecomService"

    const-string v30, "android.app.IActivityClientController"

    const-string v31, "com.android.internal.view.IInputMethodManager"

    const-string v32, "com.android.internal.view.IInputMethodSession"

    const-string v33, "android.content.IContentService"

    const-string v34, "android.app.job.IJobScheduler"

    const-string v35, "android.net.IConnectivityManager"

    const-string v36, "android.net.ITetheringConnector"

    const-string v37, "android.view.IWindowManager"

    const-string v38, "android.permission.IPermissionManager"

    const-string v39, "android.app.ILocaleManager"

    const-string v40, "com.android.internal.appwidget.IAppWidgetService"

    const-string v41, "android.hardware.display.IDisplayManager"

    const-string v42, "android.content.IClipboard"

    const-string v43, "android.hardware.input.IInputManager"

    const-string v44, "android.app.INotificationManager"

    const-string v45, "android.app.IAppTask"

    const-string v46, "android.hardware.biometrics.IAuthService"

    const-string v47, "android.os.storage.IStorageManager"

    const-string v48, "android.app.backup.IBackupManager"

    const-string v49, "android.app.IUiAutomationConnection"

    const-string v50, "android.os.IThermalService"

    const-string v51, "android.os.INetworkManagementService"

    const-string v52, "android.app.usage.IUsageStatsManager"

    const-string v53, "android.view.autofill.IAutoFillManager"

    const-string v54, "android.media.session.ISession"

    const-string v55, "android.location.ILocationManager"

    const-string v56, "android.companion.virtual.IVirtualDeviceManager"

    const-string v57, "android.speech.tts.ITextToSpeechService"

    const-string v58, "android.speech.tts.ITextToSpeechManager"

    const-string v59, "android.support.customtabs.ICustomTabsCallback"

    const-string v60, "android.support.customtabs.IEngagementSignalsCallback"

    const-string v61, "android.app.unipnp.IUnionManager"

    const-string v62, "android.app.role.IRoleManager"

    const-string v63, "android.os.IVibratorService"

    const-string v64, "android.service.textclassifier.ITextClassifierService"

    const-string v65, "android.security.advancedprotection.IAdvancedProtectionService"

    const-string v66, "org.chromium.webapk.lib.runtime_library.IWebApkApi"

    filled-new-array/range {v1 .. v68}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 174
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 5

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 190
    :try_start_3
    const-string v0, "android.os.Binder$ProxyTransactListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 191
    .local v0, "interfaceClass":Ljava/lang/Class;
    new-instance v1, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;-><init>(Landroid/net/http/internal/org/chromium/base/BinderCallsListener-IA;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    .line 192
    nop

    .line 194
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    .line 193
    invoke-static {v1, v2, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 197
    .local v1, "implementation":Ljava/lang/Object;
    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mImplementation:Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_24} :catch_25

    .line 201
    .end local v0    # "interfaceClass":Ljava/lang/Class;
    .end local v1    # "implementation":Ljava/lang/Object;
    goto :goto_2d

    .line 198
    :catch_25
    move-exception v0

    .line 200
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "BinderCallsListener"

    const-string v2, "Failed to create the listener proxy. Has the framework changed?"

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2d
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/BinderCallsListener;
    .registers 1

    .line 182
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 184
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    if-nez v0, :cond_e

    new-instance v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    .line 185
    :cond_e
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    return-object v0
.end method

.method private blacklist installListener(Ljava/lang/Object;)Z
    .registers 10
    .param p1, "listener"    # Ljava/lang/Object;

    .line 237
    const-string v0, "BinderCallsListener"

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInstalled:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    return v2

    .line 243
    :cond_8
    :try_start_8
    const-class v1, Ljava/lang/Class;

    const-string v3, "getMethod"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    const-class v5, [Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    .line 244
    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 245
    .local v1, "getMethod":Ljava/lang/reflect/Method;
    const-class v3, Landroid/os/Binder;

    const-string v4, "setProxyTransactListener"

    new-array v5, v6, [Ljava/lang/Class;

    const-string v7, "android.os.Binder$ProxyTransactListener"

    .line 251
    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v5, v2

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 247
    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 253
    .local v3, "m":Ljava/lang/reflect/Method;
    nop

    .line 254
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_3d} :catch_48
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_8 .. :try_end_3d} :catch_48
    .catch Ljava/lang/IllegalAccessException; {:try_start_8 .. :try_end_3d} :catch_48
    .catch Ljava/lang/NoSuchMethodException; {:try_start_8 .. :try_end_3d} :catch_48

    .line 262
    nop

    .line 264
    .end local v1    # "getMethod":Ljava/lang/reflect/Method;
    .end local v3    # "m":Ljava/lang/reflect/Method;
    const-string v1, "Successfully installed the Binder listener"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 265
    iput-boolean v6, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInstalled:Z

    .line 266
    return v6

    .line 255
    :catch_48
    move-exception v1

    .line 260
    .local v1, "e":Ljava/lang/ReflectiveOperationException;
    const-string v3, "Failed to install the Binder listener"

    invoke-static {v0, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    return v2
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/BinderCallsListener;)V
    .registers 3
    .param p0, "testInstance"    # Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    .line 205
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    if-eqz v0, :cond_f

    if-nez p0, :cond_7

    goto :goto_f

    .line 206
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A real instance already exists."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_f
    :goto_f
    sput-object p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->sInstance:Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    .line 210
    return-void
.end method


# virtual methods
.method public blacklist getTimeSpentInBinderCalls()Ljava/lang/Long;
    .registers 3

    .line 232
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInstalled:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    if-nez v0, :cond_9

    goto :goto_14

    .line 233
    :cond_9
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->getTimeSpentInBinderCalls()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 232
    :cond_14
    :goto_14
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist installListener()Z
    .registers 2

    .line 218
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mImplementation:Ljava/lang/Object;

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->installListener(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method blacklist setBinderCallListenerObserverForTesting(Ljava/util/function/BiConsumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 271
    .local p1, "observer":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    if-eqz v0, :cond_9

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->mInvocationHandler:Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->-$$Nest$fputmObserver(Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;Ljava/util/function/BiConsumer;)V

    .line 272
    :cond_9
    return-void
.end method
