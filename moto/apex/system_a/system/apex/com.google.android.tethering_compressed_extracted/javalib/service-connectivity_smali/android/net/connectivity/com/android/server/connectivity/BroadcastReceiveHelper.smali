.class public Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;
.super Ljava/lang/Object;
.source "BroadcastReceiveHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;,
        Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BroadcastReceiveHelper"


# instance fields
.field private final mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

.field private final mContext:Landroid/content/Context;

.field private final mExternalAppIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

.field private final mHandler:Landroid/os/Handler;

.field private final mPackageIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

.field private final mUserIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$YfUbTuJYswql4p_r_MLrSCX9oUU(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->handlePackageIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bBteYV7AV5s3P5rYA6gxmmO_Uxg(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->handleExternalAppIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$llwJi5-rMD38PPkpZNE-Emd46uc(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->handleUserIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;)V
    .registers 4

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mContext:Landroid/content/Context;

    .line 118
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    .line 119
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    .line 120
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;)V

    invoke-direct {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;-><init>(Landroid/os/Handler;Ljava/util/function/Consumer;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mPackageIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    .line 121
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;)V

    invoke-direct {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;-><init>(Landroid/os/Handler;Ljava/util/function/Consumer;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mExternalAppIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    .line 123
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;)V

    invoke-direct {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;-><init>(Landroid/os/Handler;Ljava/util/function/Consumer;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mUserIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    return-void
.end method

.method private handleExternalAppIntent(Landroid/content/Intent;)V
    .registers 4

    .line 248
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 249
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 257
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received unexpected intent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 251
    :cond_2c
    const-string v0, "android.intent.extra.changed_package_list"

    .line 252
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 253
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onExternalApplicationsAvailable([Ljava/lang/String;)V

    return-void
.end method

.method private handlePackageIntent(Landroid/content/Intent;)V
    .registers 7

    .line 217
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 218
    const-string v0, "android.intent.extra.UID"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 219
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_26

    .line 224
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Intent received with null data: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 227
    :cond_26
    invoke-virtual {v2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    .line 229
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_86

    goto :goto_59

    :sswitch_39
    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    goto :goto_59

    :cond_42
    const/4 v1, 0x2

    goto :goto_59

    :sswitch_44
    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4d

    goto :goto_59

    :cond_4d
    const/4 v1, 0x1

    goto :goto_59

    :sswitch_4f
    const-string v4, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    goto :goto_59

    :cond_58
    const/4 v1, 0x0

    :goto_59
    packed-switch v1, :pswitch_data_94

    .line 243
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received unexpected intent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 231
    :pswitch_74
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onPackageAdded(Ljava/lang/String;I)V

    return-void

    .line 235
    :pswitch_7a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onPackageRemoved(Ljava/lang/String;I)V

    return-void

    .line 239
    :pswitch_80
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onPackageReplaced(Ljava/lang/String;I)V

    return-void

    :sswitch_data_86
    .sparse-switch
        -0x304ed112 -> :sswitch_4f
        0x1f50b9c2 -> :sswitch_44
        0x5c1076e2 -> :sswitch_39
    .end sparse-switch

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_80
        :pswitch_7a
        :pswitch_74
    .end packed-switch
.end method

.method private handleUserIntent(Landroid/content/Intent;)V
    .registers 4

    .line 262
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 263
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 264
    const-string v1, "android.intent.extra.USER"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    if-nez v1, :cond_2e

    .line 268
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " broadcast without EXTRA_USER"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 272
    :cond_2e
    const-string p1, "android.intent.action.USER_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 273
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onUserAdded(Landroid/os/UserHandle;)V

    return-void

    .line 274
    :cond_3c
    const-string p1, "android.intent.action.USER_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 275
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onUserRemoved(Landroid/os/UserHandle;)V

    return-void

    .line 277
    :cond_4a
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "received unexpected intent: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public callOnUserAddedForExistingUsers()V
    .registers 4

    .line 168
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 169
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    const/4 v1, 0x1

    .line 170
    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v0

    .line 171
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 172
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mCallback:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;

    invoke-interface {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;->onUserAdded(Landroid/os/UserHandle;)V

    goto :goto_18

    :cond_2a
    return-void
.end method

.method public registerReceivers()V
    .registers 6

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 135
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 136
    const-string v2, "android.intent.action.USER_ADDED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 137
    const-string v2, "android.intent.action.USER_REMOVED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mUserIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    const-string v4, "android.permission.NETWORK_STACK"

    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 142
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 143
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 144
    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 145
    const-string v2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 146
    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 147
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mPackageIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 154
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mExternalAppIntentReceiver:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v1, v4, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method
