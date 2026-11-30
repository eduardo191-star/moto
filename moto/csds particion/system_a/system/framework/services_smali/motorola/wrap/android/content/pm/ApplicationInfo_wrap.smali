.class public Lmotorola/wrap/android/content/pm/ApplicationInfo_wrap;
.super Ljava/lang/Object;
.source "ApplicationInfo_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAudioPlaybackCaptureAllowed(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2
    .param p0, "applicationInfo"    # Landroid/content/pm/ApplicationInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isAudioPlaybackCaptureAllowed()Z

    move-result v0

    return v0
.end method
