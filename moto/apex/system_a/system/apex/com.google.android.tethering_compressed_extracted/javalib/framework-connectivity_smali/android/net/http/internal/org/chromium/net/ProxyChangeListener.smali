.class public Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;
.super Ljava/lang/Object;
.source "ProxyChangeListener.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "net"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;,
        Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;,
        Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Natives;,
        Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "ProxyChangeListener"


# instance fields
.field private blacklist mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mLooper:Landroid/os/Looper;

.field private blacklist mNativePtr:J

.field private blacklist mProxyReceiver:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

.field private blacklist mRealProxyReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic blacklist $r8$lambda$2hYAepJ8adm6ah49vXZKHLoyxng(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->lambda$updateProxyConfigFromConnectivityManager$1(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$34SbEJQJncRVwuoDMngL1yTvqgw(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->lambda$setDelegateForTesting$0(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mproxySettingsChanged(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->proxySettingsChanged(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smextractNewProxy(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->extractNewProxy(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 47
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 4

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    .line 121
    .local v0, "myLooper":Landroid/os/Looper;
    nop

    .line 122
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mLooper:Landroid/os/Looper;

    .line 123
    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mLooper:Landroid/os/Looper;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    .line 124
    return-void
.end method

.method private blacklist assertOnThread()V
    .registers 3

    .line 313
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_13

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->onThread()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_13

    .line 314
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called on ProxyChangeListener thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 316
    :cond_13
    :goto_13
    return-void
.end method

.method public static blacklist create()Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;
    .registers 1

    .line 134
    new-instance v0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;-><init>()V

    return-object v0
.end method

.method private static blacklist extractNewProxy(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .registers 4
    .param p0, "intent"    # Landroid/content/Intent;

    .line 181
    const-string v0, "ProxyChangeListener#extractNewProxy"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 182
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_26

    .line 183
    .local v1, "extras":Landroid/os/Bundle;
    if-nez v1, :cond_14

    .line 184
    nop

    .line 189
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 184
    :cond_12
    const/4 v2, 0x0

    return-object v2

    .line 187
    :cond_14
    :try_start_14
    const-string v2, "android.intent.extra.PROXY_INFO"

    .line 188
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ProxyInfo;

    .line 187
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->-$$Nest$smfromProxyInfo(Landroid/net/ProxyInfo;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object v2
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_26

    .line 189
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 187
    :cond_25
    return-object v2

    .line 181
    .end local v1    # "extras":Landroid/os/Bundle;
    :catchall_26
    move-exception v1

    if-eqz v0, :cond_31

    :try_start_29
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    throw v1
.end method

.method public static blacklist getProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "property"    # Ljava/lang/String;

    .line 139
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getProxyConfig(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;

    .line 216
    const-string v0, "ProxyChangeListener#getProxyConfig"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 219
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "connectivity"

    .line 220
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 221
    .local v1, "connectivityManager":Landroid/net/ConnectivityManager;
    nop

    .line 222
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->-$$Nest$smfromProxyInfo(Landroid/net/ProxyInfo;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object v2

    .line 224
    .local v2, "configFromConnectivityManager":Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    if-nez v2, :cond_25

    .line 225
    sget-object v3, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->DIRECT:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_62

    .line 254
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 225
    :cond_24
    return-object v3

    .line 226
    :cond_25
    :try_start_25
    iget-object v3, v2, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mHost:Ljava/lang/String;

    const-string v4, "localhost"

    .line 227
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b

    iget v3, v2, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPort:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_5b

    .line 229
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->extractNewProxy(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object v3

    .line 230
    .local v3, "configFromIntent":Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    const-string v4, "ProxyChangeListener"

    const-string v5, "configFromConnectivityManager = %s, configFromIntent = %s"

    invoke-static {v4, v5, v2, v3}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3f
    .catchall {:try_start_25 .. :try_end_3f} :catchall_62

    .line 244
    if-nez v3, :cond_48

    .line 254
    if-eqz v0, :cond_46

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 244
    :cond_46
    const/4 v4, 0x0

    return-object v4

    .line 245
    :cond_48
    :try_start_48
    iget-object v4, v3, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mHost:Ljava/lang/String;

    .line 246
    .local v4, "correctHost":Ljava/lang/String;
    iget v5, v3, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPort:I

    .line 247
    .local v5, "correctPort":I
    new-instance v6, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    iget-object v7, v2, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPacUrl:Ljava/lang/String;

    iget-object v8, v2, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mExclusionList:[Ljava/lang/String;

    invoke-direct {v6, v4, v5, v7, v8}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_48 .. :try_end_55} :catchall_62

    .line 254
    if-eqz v0, :cond_5a

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 247
    :cond_5a
    return-object v6

    .line 253
    .end local v3    # "configFromIntent":Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .end local v4    # "correctHost":Ljava/lang/String;
    .end local v5    # "correctPort":I
    :cond_5b
    nop

    .line 254
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 253
    :cond_61
    return-object v2

    .line 216
    .end local v1    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v2    # "configFromConnectivityManager":Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;
    :catchall_62
    move-exception v1

    if-eqz v0, :cond_6d

    :try_start_65
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6d
    :goto_6d
    throw v1
.end method

.method private synthetic blacklist lambda$setDelegateForTesting$0(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;)V
    .registers 2
    .param p1, "oldValue"    # Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    .line 129
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    return-void
.end method

.method private synthetic blacklist lambda$updateProxyConfigFromConnectivityManager$1(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 259
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->getProxyConfig(Landroid/content/Intent;)Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->proxySettingsChanged(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;)V

    return-void
.end method

.method private blacklist onThread()Z
    .registers 3

    .line 309
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mLooper:Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist proxySettingsChanged(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;)V
    .registers 11
    .param p1, "cfg"    # Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;

    .line 193
    const-string v0, "ProxyChangeListener#proxySettingsChanged"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v1

    .line 194
    .local v1, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    .line 196
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    if-eqz v0, :cond_12

    .line 198
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;->proxySettingsChanged()V

    .line 200
    :cond_12
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mNativePtr:J
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_43

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_20

    .line 211
    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 201
    :cond_1f
    return-void

    .line 204
    :cond_20
    if-eqz p1, :cond_34

    .line 205
    :try_start_22
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListenerJni;->get()Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    iget-object v5, p1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mHost:Ljava/lang/String;

    iget v6, p1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPort:I

    iget-object v7, p1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPacUrl:Ljava/lang/String;

    iget-object v8, p1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyConfig;->mExclusionList:[Ljava/lang/String;

    .line 206
    invoke-interface/range {v2 .. v8}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Natives;->proxySettingsChangedTo(JLjava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_3d

    .line 209
    :cond_34
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListenerJni;->get()Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Natives;

    move-result-object v0

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    invoke-interface {v0, v2, v3}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Natives;->proxySettingsChanged(J)V
    :try_end_3d
    .catchall {:try_start_22 .. :try_end_3d} :catchall_43

    .line 211
    :goto_3d
    if-eqz v1, :cond_42

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 212
    .end local v1    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_42
    return-void

    .line 193
    .restart local v1    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_43
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_4f

    :try_start_47
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    :goto_4f
    throw v2
.end method

.method private blacklist registerBroadcastReceiver()V
    .registers 5

    .line 263
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    .line 264
    nop

    .line 265
    nop

    .line 267
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 268
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 270
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener-IA;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    .line 271
    nop

    .line 277
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->isSdkSandboxProcess()Z

    move-result v1

    if-nez v1, :cond_2c

    .line 285
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 284
    invoke-static {v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerNonExportedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 290
    :cond_2c
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ProxyBroadcastReceiver;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/net/ProxyBroadcastReceiver;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    .line 292
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    .line 291
    invoke-static {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 294
    return-void
.end method

.method private blacklist runOnThread(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 319
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->onThread()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 320
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_f

    .line 322
    :cond_a
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 324
    :goto_f
    return-void
.end method

.method private blacklist unregisterBroadcastReceiver()V
    .registers 3

    .line 297
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    .line 298
    nop

    .line 300
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 301
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1a

    .line 302
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 304
    :cond_1a
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    .line 305
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    .line 306
    return-void
.end method


# virtual methods
.method public blacklist setDelegateForTesting(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;)V
    .registers 4
    .param p1, "delegate"    # Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    .line 127
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    .line 128
    .local v0, "oldValue":Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mDelegate:Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;

    .line 129
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$Delegate;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 130
    return-void
.end method

.method public blacklist start(J)V
    .registers 6
    .param p1, "nativePtr"    # J

    .line 144
    const-string v0, "ProxyChangeListener.start"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 145
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    .line 146
    nop

    .line 147
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    .line 148
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->registerBroadcastReceiver()V
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_15

    .line 149
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 150
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_14
    return-void

    .line 144
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_15
    move-exception v1

    if-eqz v0, :cond_20

    :try_start_18
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_20

    :catchall_1c
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    :goto_20
    throw v1
.end method

.method public blacklist stop()V
    .registers 3

    .line 154
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    .line 155
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    .line 156
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->unregisterBroadcastReceiver()V

    .line 157
    return-void
.end method

.method blacklist updateProxyConfigFromConnectivityManager(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 259
    new-instance v0, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;Landroid/content/Intent;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/ProxyChangeListener;->runOnThread(Ljava/lang/Runnable;)V

    .line 260
    return-void
.end method
