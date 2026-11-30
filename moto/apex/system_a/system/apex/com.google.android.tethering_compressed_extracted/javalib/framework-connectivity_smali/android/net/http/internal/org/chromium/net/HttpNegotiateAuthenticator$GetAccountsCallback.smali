.class Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;
.super Ljava/lang/Object;
.source "HttpNegotiateAuthenticator.java"

# interfaces
.implements Landroid/accounts/AccountManagerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetAccountsCallback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/accounts/AccountManagerCallback<",
        "[",
        "Landroid/accounts/Account;",
        ">;"
    }
.end annotation


# instance fields
.field private final blacklist mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V
    .registers 3
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;
    .param p2, "requestData"    # Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->this$0:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    .line 113
    return-void
.end method


# virtual methods
.method public whitelist run(Landroid/accounts/AccountManagerFuture;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/accounts/AccountManagerFuture<",
            "[",
            "Landroid/accounts/Account;",
            ">;)V"
        }
    .end annotation

    .line 119
    .local p1, "future":Landroid/accounts/AccountManagerFuture;, "Landroid/accounts/AccountManagerFuture<[Landroid/accounts/Account;>;"
    const-string v1, "net_auth"

    const/4 v2, 0x0

    :try_start_3
    invoke-interface {p1}, Landroid/accounts/AccountManagerFuture;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/accounts/Account;
    :try_end_9
    .catch Landroid/accounts/OperationCanceledException; {:try_start_3 .. :try_end_9} :catch_89
    .catch Landroid/accounts/AuthenticatorException; {:try_start_3 .. :try_end_9} :catch_89
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_9} :catch_89

    .line 126
    .local v0, "accounts":[Landroid/accounts/Account;
    nop

    .line 128
    array-length v3, v0

    const/16 v4, -0x155

    if-nez v3, :cond_20

    .line 129
    const-string v3, "ERR_MISSING_AUTH_CREDENTIALS: No account provided for the kerberos authentication. Please verify the configuration policies and that the CONTACTS runtime permission is granted. "

    invoke-static {v1, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v1

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-wide v5, v3, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 135
    invoke-interface {v1, v5, v6, v4, v2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 139
    return-void

    .line 142
    :cond_20
    array-length v3, v0

    const/4 v5, 0x1

    if-le v3, v5, :cond_3a

    .line 143
    array-length v3, v0

    .line 148
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 143
    const-string v5, "ERR_MISSING_AUTH_CREDENTIALS: Found %d accounts eligible for the kerberos authentication. Please fix the configuration by providing a single account."

    invoke-static {v1, v5, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v1

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-wide v5, v3, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 150
    invoke-interface {v1, v5, v6, v4, v2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 154
    return-void

    .line 157
    :cond_3a
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->this$0:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;

    .line 158
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 157
    const-string v6, "android.permission.USE_CREDENTIALS"

    invoke-virtual {v3, v4, v6, v5}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;->lacksPermission(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5b

    .line 164
    const-string v3, "ERR_MISCONFIGURED_AUTH_ENVIRONMENT: USE_CREDENTIALS permission not granted. Aborting authentication."

    invoke-static {v1, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v1

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-wide v3, v3, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 169
    const/16 v5, -0x157

    invoke-interface {v1, v3, v4, v5, v2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 173
    return-void

    .line 175
    :cond_5b
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    iput-object v2, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->account:Landroid/accounts/Account;

    .line 176
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->accountManager:Landroid/accounts/AccountManager;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-object v3, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->account:Landroid/accounts/Account;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-object v4, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->authTokenType:Ljava/lang/String;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->options:Landroid/os/Bundle;

    new-instance v7, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetTokenCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->this$0:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;

    iget-object v6, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    invoke-direct {v7, v1, v6}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetTokenCallback;-><init>(Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;)V

    new-instance v8, Landroid/os/Handler;

    .line 182
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v8, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 176
    const/4 v6, 0x1

    invoke-virtual/range {v2 .. v8}, Landroid/accounts/AccountManager;->getAuthToken(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;ZLandroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;

    .line 183
    return-void

    .line 120
    .end local v0    # "accounts":[Landroid/accounts/Account;
    :catch_89
    move-exception v0

    .line 121
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "ERR_UNEXPECTED: Error while attempting to retrieve accounts."

    invoke-static {v1, v3, v0}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 122
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticatorJni;->get()Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;

    move-result-object v1

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$GetAccountsCallback;->mRequestData:Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;

    iget-wide v3, v3, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 123
    const/16 v5, -0x9

    invoke-interface {v1, v3, v4, v5, v2}, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$Natives;->setResult(JILjava/lang/String;)V

    .line 125
    return-void
.end method
