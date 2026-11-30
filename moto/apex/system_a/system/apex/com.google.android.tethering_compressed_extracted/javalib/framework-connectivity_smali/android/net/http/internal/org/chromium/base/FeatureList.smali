.class public Landroid/net/http/internal/org/chromium/base/FeatureList;
.super Ljava/lang/Object;
.source "FeatureList.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/FeatureList$Natives;
    }
.end annotation


# static fields
.field private static blacklist sDisableNativeForTesting:Z


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getDisableNativeForTesting()Z
    .registers 1

    .line 71
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/FeatureList;->sDisableNativeForTesting:Z

    return v0
.end method

.method public static blacklist isInitialized()Z
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 34
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/FeatureList;->sDisableNativeForTesting:Z

    if-eqz v0, :cond_8

    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    if-nez v0, :cond_e

    .line 35
    :cond_8
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureList;->isNativeInitialized()Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 34
    :goto_11
    return v0
.end method

.method public static blacklist isNativeInitialized()Z
    .registers 1

    .line 42
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getInstance()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return v0

    .line 51
    :cond_c
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureListJni;->get()Landroid/net/http/internal/org/chromium/base/FeatureList$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/FeatureList$Natives;->isInitialized()Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$setDisableNativeForTesting$0(Z)V
    .registers 1
    .param p0, "prev"    # Z

    .line 64
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/FeatureList;->sDisableNativeForTesting:Z

    return-void
.end method

.method public static blacklist setDisableNativeForTesting(Z)V
    .registers 3
    .param p0, "value"    # Z

    .line 62
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/FeatureList;->sDisableNativeForTesting:Z

    .line 63
    .local v0, "prev":Z
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/FeatureList;->sDisableNativeForTesting:Z

    .line 64
    new-instance v1, Landroid/net/http/internal/org/chromium/base/FeatureList$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/FeatureList$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 65
    return-void
.end method
