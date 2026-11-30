.class public abstract Landroid/net/http/internal/org/chromium/base/PathService;
.super Ljava/lang/Object;
.source "PathService.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/PathService$Natives;
    }
.end annotation


# static fields
.field public static final blacklist DIR_MODULE:I = 0x3


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist override(ILjava/lang/String;)V
    .registers 3
    .param p0, "what"    # I
    .param p1, "path"    # Ljava/lang/String;

    .line 25
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PathServiceJni;->get()Landroid/net/http/internal/org/chromium/base/PathService$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/PathService$Natives;->override(ILjava/lang/String;)V

    .line 26
    return-void
.end method
