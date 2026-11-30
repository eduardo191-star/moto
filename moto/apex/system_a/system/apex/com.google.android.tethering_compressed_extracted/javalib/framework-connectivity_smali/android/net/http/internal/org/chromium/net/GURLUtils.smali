.class public final Landroid/net/http/internal/org/chromium/net/GURLUtils;
.super Ljava/lang/Object;
.source "GURLUtils.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "net"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/GURLUtils$Natives;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getOrigin(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "url"    # Ljava/lang/String;

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/GURLUtilsJni;->get()Landroid/net/http/internal/org/chromium/net/GURLUtils$Natives;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/http/internal/org/chromium/net/GURLUtils$Natives;->getOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
