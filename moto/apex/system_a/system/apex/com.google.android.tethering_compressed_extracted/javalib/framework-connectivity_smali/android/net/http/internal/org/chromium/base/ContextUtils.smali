.class public Landroid/net/http/internal/org/chromium/base/ContextUtils;
.super Ljava/lang/Object;
.source "ContextUtils.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/ContextUtils$Holder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "ContextUtils"

.field private static blacklist sApplicationContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smfetchAppSharedPreferences()Landroid/content/SharedPreferences;
    .registers 1

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->fetchAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 27
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist activityFromContext(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 184
    nop

    :goto_1
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_15

    .line 185
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_d

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    .line 187
    :cond_d
    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_1

    .line 190
    :cond_15
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist fetchAppSharedPreferences()Landroid/content/SharedPreferences;
    .registers 3

    .line 83
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowDiskWrites()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v0

    .line 84
    .local v0, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_4
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_12

    .line 85
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 84
    :cond_11
    return-object v1

    .line 83
    :catchall_12
    move-exception v1

    if-eqz v0, :cond_1d

    :try_start_15
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw v1
.end method

.method public static blacklist getAppSharedPreferences()Landroid/content/SharedPreferences;
    .registers 1

    .line 96
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils$Holder;->-$$Nest$sfgetsSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getApplicationContext()Landroid/content/Context;
    .registers 1

    .line 53
    nop

    .line 54
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ContextUtils;->sApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method public static blacklist getProcessName()Ljava/lang/String;
    .registers 1

    .line 155
    nop

    .line 156
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist initApplicationContext(Landroid/content/Context;)V
    .registers 1
    .param p0, "appContext"    # Landroid/content/Context;

    .line 68
    nop

    .line 71
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->initJavaSideApplicationContext(Landroid/content/Context;)V

    .line 72
    return-void
.end method

.method public static blacklist initApplicationContextForTests(Landroid/content/Context;)V
    .registers 4
    .param p0, "appContext"    # Landroid/content/Context;

    .line 107
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ContextUtils;->sApplicationContext:Landroid/content/Context;

    .line 108
    .local v0, "prevValue":Landroid/content/Context;
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->initJavaSideApplicationContext(Landroid/content/Context;)V

    .line 112
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils$Holder;->-$$Nest$sfgetsSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 113
    .local v1, "prevPrefs":Landroid/content/SharedPreferences;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->fetchAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ContextUtils$Holder;->-$$Nest$sfputsSharedPreferences(Landroid/content/SharedPreferences;)V

    .line 115
    new-instance v2, Landroid/net/http/internal/org/chromium/base/ContextUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Landroid/net/http/internal/org/chromium/base/ContextUtils$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 120
    return-void
.end method

.method private static blacklist initJavaSideApplicationContext(Landroid/content/Context;)V
    .registers 2
    .param p0, "appContext"    # Landroid/content/Context;

    .line 123
    nop

    .line 125
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_f

    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_f

    .line 126
    new-instance v0, Landroid/content/ContextWrapper;

    invoke-direct {v0, p0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    move-object p0, v0

    .line 128
    :cond_f
    sput-object p0, Landroid/net/http/internal/org/chromium/base/ContextUtils;->sApplicationContext:Landroid/content/Context;

    .line 129
    return-void
.end method

.method public static blacklist isIsolatedProcess()Z
    .registers 1

    .line 137
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    move-result v0

    return v0
.end method

.method public static blacklist isProcess64Bit()Z
    .registers 1

    .line 172
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v0

    return v0
.end method

.method public static blacklist isSdkSandboxProcess()Z
    .registers 2

    .line 144
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_b

    .line 145
    invoke-static {}, Landroid/os/Process;->isSdkSandbox()Z

    move-result v0

    return v0

    .line 147
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic blacklist lambda$initApplicationContextForTests$0(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 2
    .param p0, "prevValue"    # Landroid/content/Context;
    .param p1, "prevPrefs"    # Landroid/content/SharedPreferences;

    .line 117
    sput-object p0, Landroid/net/http/internal/org/chromium/base/ContextUtils;->sApplicationContext:Landroid/content/Context;

    .line 118
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/ContextUtils$Holder;->-$$Nest$sfputsSharedPreferences(Landroid/content/SharedPreferences;)V

    .line 119
    return-void
.end method

.method private static blacklist registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;
    .param p3, "permission"    # Ljava/lang/String;
    .param p4, "scheduler"    # Landroid/os/Handler;
    .param p5, "flags"    # I

    .line 322
    nop

    .line 323
    invoke-virtual/range {p0 .. p5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist registerExportedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;)Landroid/content/Intent;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;
    .param p3, "permission"    # Ljava/lang/String;

    .line 249
    const/4 v4, 0x0

    const/4 v5, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "receiver":Landroid/content/BroadcastReceiver;
    .end local p2    # "filter":Landroid/content/IntentFilter;
    .end local p3    # "permission":Ljava/lang/String;
    .local v0, "context":Landroid/content/Context;
    .local v1, "receiver":Landroid/content/BroadcastReceiver;
    .local v2, "filter":Landroid/content/IntentFilter;
    .local v3, "permission":Ljava/lang/String;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist registerNonExportedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;

    .line 292
    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "receiver":Landroid/content/BroadcastReceiver;
    .end local p2    # "filter":Landroid/content/IntentFilter;
    .local v0, "context":Landroid/content/Context;
    .local v1, "receiver":Landroid/content/BroadcastReceiver;
    .local v2, "filter":Landroid/content/IntentFilter;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist registerNonExportedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Landroid/os/Handler;)Landroid/content/Intent;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;
    .param p3, "scheduler"    # Landroid/os/Handler;

    .line 306
    const/4 v3, 0x0

    const/4 v5, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "receiver":Landroid/content/BroadcastReceiver;
    .end local p2    # "filter":Landroid/content/IntentFilter;
    .end local p3    # "scheduler":Landroid/os/Handler;
    .local v0, "context":Landroid/content/Context;
    .local v1, "receiver":Landroid/content/BroadcastReceiver;
    .local v2, "filter":Landroid/content/IntentFilter;
    .local v4, "scheduler":Landroid/os/Handler;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;

    .line 214
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "receiver":Landroid/content/BroadcastReceiver;
    .end local p2    # "filter":Landroid/content/IntentFilter;
    .local v0, "context":Landroid/content/Context;
    .local v1, "receiver":Landroid/content/BroadcastReceiver;
    .local v2, "filter":Landroid/content/IntentFilter;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Landroid/os/Handler;)Landroid/content/Intent;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;
    .param p3, "scheduler"    # Landroid/os/Handler;

    .line 223
    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "receiver":Landroid/content/BroadcastReceiver;
    .end local p2    # "filter":Landroid/content/IntentFilter;
    .end local p3    # "scheduler":Landroid/os/Handler;
    .local v0, "context":Landroid/content/Context;
    .local v1, "receiver":Landroid/content/BroadcastReceiver;
    .local v2, "filter":Landroid/content/IntentFilter;
    .local v4, "scheduler":Landroid/os/Handler;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method
