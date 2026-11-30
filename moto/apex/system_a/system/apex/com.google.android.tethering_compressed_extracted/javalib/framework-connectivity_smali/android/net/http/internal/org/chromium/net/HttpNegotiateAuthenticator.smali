.class public Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;
.super Ljava/lang/Object;
.source "HttpNegotiateAuthenticator.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "net::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;,
        Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;,
        Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;,
        Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetTokenCallback;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "net_auth"


# instance fields
.field private final blacklist mAccountType:Ljava/lang/String;

.field private blacklist mSpnegoContext:Landroid/os/Bundle;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mprocessResult(Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;Landroid/os/Bundle;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->processResult(Landroid/os/Bundle;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 64
    return-void
.end method

.method protected constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "accountType"    # Ljava/lang/String;

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 242
    nop

    .line 243
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mAccountType:Ljava/lang/String;

    .line 244
    return-void
.end method

.method static blacklist create(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;
    .registers 2
    .param p0, "accountType"    # Ljava/lang/String;

    .line 252
    new-instance v0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private blacklist processResult(Landroid/os/Bundle;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V
    .registers 8
    .param p1, "result"    # Landroid/os/Bundle;
    .param p2, "requestData"    # Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    .line 303
    const-string v0, "spnegoContext"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mSpnegoContext:Landroid/os/Bundle;

    .line 305
    const-string v0, "spnegoResult"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    packed-switch v0, :pswitch_data_42

    .line 338
    const/16 v0, -0x9

    .local v0, "status":I
    goto :goto_31

    .line 335
    .end local v0    # "status":I
    :pswitch_15
    const/16 v0, -0x149

    .line 336
    .restart local v0    # "status":I
    goto :goto_31

    .line 332
    .end local v0    # "status":I
    :pswitch_18
    const/16 v0, -0x158

    .line 333
    .restart local v0    # "status":I
    goto :goto_31

    .line 329
    .end local v0    # "status":I
    :pswitch_1b
    const/16 v0, -0x155

    .line 330
    .restart local v0    # "status":I
    goto :goto_31

    .line 326
    .end local v0    # "status":I
    :pswitch_1e
    const/16 v0, -0x153

    .line 327
    .restart local v0    # "status":I
    goto :goto_31

    .line 323
    .end local v0    # "status":I
    :pswitch_21
    const/16 v0, -0x152

    .line 324
    .restart local v0    # "status":I
    goto :goto_31

    .line 320
    .end local v0    # "status":I
    :pswitch_24
    const/16 v0, -0x140

    .line 321
    .restart local v0    # "status":I
    goto :goto_31

    .line 317
    .end local v0    # "status":I
    :pswitch_27
    const/16 v0, -0x156

    .line 318
    .restart local v0    # "status":I
    goto :goto_31

    .line 314
    .end local v0    # "status":I
    :pswitch_2a
    const/4 v0, -0x3

    .line 315
    .restart local v0    # "status":I
    goto :goto_31

    .line 311
    .end local v0    # "status":I
    :pswitch_2c
    const/16 v0, -0x9

    .line 312
    .restart local v0    # "status":I
    goto :goto_31

    .line 308
    .end local v0    # "status":I
    :pswitch_2f
    const/4 v0, 0x0

    .line 309
    .restart local v0    # "status":I
    nop

    .line 340
    :goto_31
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v1

    iget-wide v2, p2, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 344
    const-string v4, "authtoken"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 341
    invoke-interface {v1, v2, v3, v0, v4}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 345
    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2c
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private blacklist requestTokenWithActivity(Landroid/content/Context;Landroid/app/Activity;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;[Ljava/lang/String;)V
    .registers 24
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "requestData"    # Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;
    .param p4, "features"    # [Ljava/lang/String;

    .line 399
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/4 v2, 0x0

    .line 401
    .local v2, "isPreM":Z
    if-eqz v2, :cond_a

    const-string v3, "android.permission.MANAGE_ACCOUNTS"

    goto :goto_c

    :cond_a
    const-string v3, "android.permission.GET_ACCOUNTS"

    .line 410
    .local v3, "permission":Ljava/lang/String;
    :goto_c
    move-object/from16 v4, p1

    invoke-virtual {v0, v4, v3, v2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->lacksPermission(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 411
    const-string v5, "net_auth"

    const-string v6, "ERR_MISCONFIGURED_AUTH_ENVIRONMENT: %s permission not granted. Aborting authentication"

    invoke-static {v5, v6, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 416
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v5

    iget-wide v6, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 417
    const/16 v8, -0x157

    const/4 v9, 0x0

    invoke-interface {v5, v6, v7, v8, v9}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 421
    return-void

    .line 424
    :cond_28
    iget-object v10, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->accountManager:Landroid/accounts/AccountManager;

    iget-object v11, v0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mAccountType:Ljava/lang/String;

    iget-object v12, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->authTokenType:Ljava/lang/String;

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->options:Landroid/os/Bundle;

    new-instance v6, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetTokenCallback;

    invoke-direct {v6, v0, v1}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetTokenCallback;-><init>(Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V

    new-instance v7, Landroid/os/Handler;

    .line 432
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 424
    const/4 v15, 0x0

    move-object/from16 v14, p2

    move-object/from16 v13, p4

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    invoke-virtual/range {v10 .. v18}, Landroid/accounts/AccountManager;->getAuthTokenByFeatures(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/app/Activity;Landroid/os/Bundle;Landroid/os/Bundle;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;

    .line 433
    return-void
.end method

.method private blacklist requestTokenWithoutActivity(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;[Ljava/lang/String;)V
    .registers 9
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "requestData"    # Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;
    .param p3, "features"    # [Ljava/lang/String;

    .line 357
    const-string v0, "android.permission.GET_ACCOUNTS"

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->lacksPermission(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 365
    const-string v0, "net_auth"

    const-string v1, "ERR_MISCONFIGURED_AUTH_ENVIRONMENT: GET_ACCOUNTS permission not granted. Aborting authentication."

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v0

    iget-wide v1, p2, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 370
    const/16 v3, -0x157

    const/4 v4, 0x0

    invoke-interface {v0, v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 374
    return-void

    .line 376
    :cond_1d
    iget-object v0, p2, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->accountManager:Landroid/accounts/AccountManager;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mAccountType:Ljava/lang/String;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;

    invoke-direct {v2, p0, p2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;-><init>(Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V

    new-instance v3, Landroid/os/Handler;

    .line 380
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 376
    invoke-virtual {v0, v1, p3, v2, v3}, Landroid/accounts/AccountManager;->getAccountsByTypeAndFeatures(Ljava/lang/String;[Ljava/lang/String;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;

    .line 381
    return-void
.end method


# virtual methods
.method blacklist getNextAuthToken(JLjava/lang/String;Ljava/lang/String;Z)V
    .registers 15
    .param p1, "nativeResultObject"    # J
    .param p3, "principal"    # Ljava/lang/String;
    .param p4, "authToken"    # Ljava/lang/String;
    .param p5, "canDelegate"    # Z

    .line 270
    nop

    .line 272
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 273
    .local v0, "applicationContext":Landroid/content/Context;
    const-string v1, "SPNEGO"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 275
    .local v1, "features":[Ljava/lang/String;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    move-object v7, v2

    .line 276
    .local v7, "options":Landroid/os/Bundle;
    if-eqz p4, :cond_18

    .line 277
    const-string v2, "incomingAuthToken"

    invoke-virtual {v7, v2, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    :cond_18
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mSpnegoContext:Landroid/os/Bundle;

    if-eqz v2, :cond_23

    .line 280
    const-string v2, "spnegoContext"

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->mSpnegoContext:Landroid/os/Bundle;

    invoke-virtual {v7, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 282
    :cond_23
    const-string v2, "canDelegate"

    invoke-virtual {v7, v2, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 283
    new-instance v3, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    .line 286
    invoke-static {v0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SPNEGO:HOSTBASED:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-wide v4, p1

    .end local p1    # "nativeResultObject":J
    .local v4, "nativeResultObject":J
    invoke-direct/range {v3 .. v8}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;-><init>(JLandroid/accounts/AccountManager;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 290
    .local v3, "requestData":Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getLastTrackedFocusedActivity()Landroid/app/Activity;

    move-result-object p1

    .line 291
    .local p1, "activity":Landroid/app/Activity;
    if-nez p1, :cond_4f

    .line 292
    invoke-direct {p0, v0, v3, v1}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->requestTokenWithoutActivity(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;[Ljava/lang/String;)V

    goto :goto_52

    .line 294
    :cond_4f
    invoke-direct {p0, v0, p1, v3, v1}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->requestTokenWithActivity(Landroid/content/Context;Landroid/app/Activity;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;[Ljava/lang/String;)V

    .line 296
    :goto_52
    return-void
.end method

.method blacklist lacksPermission(Landroid/content/Context;Ljava/lang/String;Z)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "permission"    # Ljava/lang/String;
    .param p3, "onlyPreM"    # Z

    .line 441
    const/4 v0, 0x0

    if-eqz p3, :cond_4

    return v0

    .line 443
    :cond_4
    nop

    .line 444
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {p1, p2, v1, v2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    .line 445
    .local v1, "permissionResult":I
    if-eqz v1, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0
.end method
