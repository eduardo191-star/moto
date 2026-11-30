.class public Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;
.super Ljava/lang/Object;
.source "PlayAllSoundsOnSpeakerPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PlayAllSoundsOnSpeakerPolicy"


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->setContext(Landroid/content/Context;)V

    return-void
.end method

.method private setContext(Landroid/content/Context;)V
    .registers 2

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public isPlayAllSoundsOnSpeakerEnforced()Z
    .registers 3

    .line 53
    :try_start_0
    const-string p0, "persist.sys.play_all_sounds_on_speaker"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 54
    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_16

    :catch_d
    move-exception p0

    .line 56
    sget-object v0, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->TAG:Ljava/lang/String;

    const-string v1, "isPlayAllSoundsOnSpeakerEnforced failed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public resetPlayAllSoundsOnSpeakerPolicy()V
    .registers 2

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->setPlayAllSoundsOnSpeakerState(Z)V

    return-void
.end method

.method public setPlayAllSoundsOnSpeakerState(Z)V
    .registers 3

    .line 38
    const-string p0, "persist.sys.play_all_sounds_on_speaker"

    if-eqz p1, :cond_c

    .line 39
    :try_start_4
    const-string p1, "1"

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19

    :catch_a
    move-exception p0

    goto :goto_12

    .line 42
    :cond_c
    const-string p1, "0"

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_a

    goto :goto_19

    .line 46
    :goto_12
    sget-object p1, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->TAG:Ljava/lang/String;

    const-string v0, "setPlayAllSoundsOnSpeakerState failed"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_19
    return-void
.end method
