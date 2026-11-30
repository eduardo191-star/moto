.class Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;
.super Ljava/lang/Object;
.source "HttpNegotiateAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RequestData"
.end annotation


# instance fields
.field public blacklist account:Landroid/accounts/Account;

.field public final blacklist accountManager:Landroid/accounts/AccountManager;

.field public final blacklist authTokenType:Ljava/lang/String;

.field public final blacklist nativeResultObject:J

.field public final blacklist options:Landroid/os/Bundle;


# direct methods
.method constructor blacklist <init>(JLandroid/accounts/AccountManager;Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 6
    .param p1, "nativeResultObject"    # J
    .param p3, "accountManager"    # Landroid/accounts/AccountManager;
    .param p4, "options"    # Landroid/os/Bundle;
    .param p5, "authTokenType"    # Ljava/lang/String;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->nativeResultObject:J

    .line 97
    iput-object p3, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->accountManager:Landroid/accounts/AccountManager;

    .line 98
    iput-object p4, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->options:Landroid/os/Bundle;

    .line 99
    iput-object p5, p0, Landroid/net/http/internal/org/chromium/net/HttpNegotiateAuthenticator$RequestData;->authTokenType:Ljava/lang/String;

    .line 100
    return-void
.end method
