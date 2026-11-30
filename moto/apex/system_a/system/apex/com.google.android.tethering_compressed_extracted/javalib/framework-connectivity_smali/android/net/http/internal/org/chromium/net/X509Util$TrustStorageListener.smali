.class final Landroid/net/http/internal/org/chromium/net/X509Util$TrustStorageListener;
.super Landroid/content/BroadcastReceiver;
.source "X509Util.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/X509Util;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrustStorageListener"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/X509Util-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/X509Util$TrustStorageListener;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 60
    const-string v0, "Unable to reload the default TrustManager"

    const-string v1, "X509Util"

    const/4 v2, 0x0

    .line 61
    .local v2, "shouldReloadTrustManager":Z
    nop

    .line 62
    const-string v3, "android.security.action.TRUST_STORE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 63
    const/4 v2, 0x1

    goto :goto_44

    .line 64
    :cond_14
    const-string v3, "android.security.action.KEYCHAIN_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 65
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/X509UtilJni;->get()Landroid/net/http/internal/org/chromium/net/X509Util$Natives;

    move-result-object v3

    invoke-interface {v3}, Landroid/net/http/internal/org/chromium/net/X509Util$Natives;->notifyClientCertStoreChanged()V

    goto :goto_44

    .line 66
    :cond_28
    const-string v3, "android.security.action.KEY_ACCESS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 67
    const-string v3, "android.security.extra.KEY_ACCESSIBLE"

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_44

    .line 70
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/X509UtilJni;->get()Landroid/net/http/internal/org/chromium/net/X509Util$Natives;

    move-result-object v3

    invoke-interface {v3}, Landroid/net/http/internal/org/chromium/net/X509Util$Natives;->notifyClientCertStoreChanged()V

    .line 84
    :cond_44
    :goto_44
    if-eqz v2, :cond_59

    .line 86
    :try_start_46
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/X509Util;->-$$Nest$smreloadDefaultTrustManager()V
    :try_end_49
    .catch Ljava/security/cert/CertificateException; {:try_start_46 .. :try_end_49} :catch_54
    .catch Ljava/security/KeyStoreException; {:try_start_46 .. :try_end_49} :catch_4f
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_46 .. :try_end_49} :catch_4a

    .line 93
    :goto_49
    goto :goto_59

    .line 91
    :catch_4a
    move-exception v3

    .line 92
    .local v3, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-static {v1, v0, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_59

    .line 89
    .end local v3    # "e":Ljava/security/NoSuchAlgorithmException;
    :catch_4f
    move-exception v3

    .line 90
    .local v3, "e":Ljava/security/KeyStoreException;
    invoke-static {v1, v0, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v3    # "e":Ljava/security/KeyStoreException;
    goto :goto_49

    .line 87
    :catch_54
    move-exception v3

    .line 88
    .local v3, "e":Ljava/security/cert/CertificateException;
    invoke-static {v1, v0, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v3    # "e":Ljava/security/cert/CertificateException;
    goto :goto_49

    .line 95
    :cond_59
    :goto_59
    return-void
.end method
