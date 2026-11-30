.class public Landroid/net/http/internal/org/chromium/base/version_info/VersionConstantsBridge;
.super Ljava/lang/Object;
.source "VersionConstantsBridge.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "version_info::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/version_info/VersionConstantsBridge$Natives;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getChannel()I
    .registers 1

    .line 19
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist setChannel(I)V
    .registers 2
    .param p0, "channel"    # I

    .line 23
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/version_info/VersionConstantsBridgeJni;->get()Landroid/net/http/internal/org/chromium/base/version_info/VersionConstantsBridge$Natives;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/http/internal/org/chromium/base/version_info/VersionConstantsBridge$Natives;->nativeSetChannel(I)V

    .line 24
    return-void
.end method
