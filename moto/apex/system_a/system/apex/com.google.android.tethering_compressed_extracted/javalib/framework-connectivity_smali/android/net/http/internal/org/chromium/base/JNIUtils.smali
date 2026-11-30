.class public Landroid/net/http/internal/org/chromium/base/JNIUtils;
.super Ljava/lang/Object;
.source "JNIUtils.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "JNIUtils"

.field private static final blacklist sJniClassLoader:Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/JNIUtils;->sJniClassLoader:Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getSplitClassLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;
    .registers 5
    .param p0, "splitName"    # Ljava/lang/String;

    .line 28
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 29
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->isIsolatedSplitInstalled(Ljava/lang/String;)Z

    move-result v0

    .line 30
    .local v0, "isInstalled":Z
    const-string v1, "Init JNI Classloader for %s. isInstalled=%b"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "JNIUtils"

    invoke-static {v3, v1, p0, v2}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    if-eqz v0, :cond_1c

    .line 33
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/BundleUtils;->getOrCreateSplitClassLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v1

    return-object v1

    .line 42
    .end local v0    # "isInstalled":Z
    :cond_1c
    sget-object v0, Landroid/net/http/internal/org/chromium/base/JNIUtils;->sJniClassLoader:Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;

    return-object v0
.end method

.method public static blacklist setDefaultClassLoader(Ljava/lang/ClassLoader;)V
    .registers 2
    .param p0, "classLoader"    # Ljava/lang/ClassLoader;

    .line 51
    sget-object v0, Landroid/net/http/internal/org/chromium/base/JNIUtils;->sJniClassLoader:Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;

    iput-object p0, v0, Landroid/net/http/internal/org/chromium/base/JNIUtils$JniClassLoader;->mDelegate:Ljava/lang/ClassLoader;

    .line 52
    return-void
.end method
