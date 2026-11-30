.class final Lcom/android/server/audio/AudioService$LoadSoundEffectReply;
.super Ljava/lang/Object;
.source "AudioService.java"

# interfaces
.implements Lcom/android/server/audio/SoundEffectsHelper$OnEffectsLoadCompleteHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/audio/AudioService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LoadSoundEffectReply"
.end annotation


# static fields
.field private static final SOUND_EFFECTS_ERROR:I = -0x1

.field private static final SOUND_EFFECTS_LOADED:I = 0x0

.field private static final SOUND_EFFECTS_LOADING:I = 0x1

.field private static final SOUND_EFFECTS_LOAD_TIMEOUT_MS:I = 0x1388


# instance fields
.field private mStatus:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 6775
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6782
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/audio/AudioService$LoadSoundEffectReply;->mStatus:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/audio/AudioService$LoadSoundEffectReply-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/audio/AudioService$LoadSoundEffectReply;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run(Z)V
    .registers 3
    .param p1, "success"    # Z

    monitor-enter p0

    .line 6786
    if-eqz p1, :cond_5

    const/4 v0, 0x0

    goto :goto_6

    :cond_5
    const/4 v0, -0x1

    :goto_6
    :try_start_6
    iput v0, p0, Lcom/android/server/audio/AudioService$LoadSoundEffectReply;->mStatus:I

    .line 6787
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_d

    .line 6788
    monitor-exit p0

    return-void

    .line 6785
    .end local p0    # "this":Lcom/android/server/audio/AudioService$LoadSoundEffectReply;
    .end local p1    # "success":Z
    :catchall_d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized waitForLoaded(I)Z
    .registers 5
    .param p1, "attempts"    # I

    monitor-enter p0

    .line 6791
    nop

    :goto_2
    :try_start_2
    iget v0, p0, Lcom/android/server/audio/AudioService$LoadSoundEffectReply;->mStatus:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_11

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    add-int/lit8 v0, p1, -0x1

    .end local p1    # "attempts":I
    .local v0, "attempts":I
    if-lez p1, :cond_1e

    .line 6793
    const-wide/16 v1, 0x1388

    :try_start_d
    invoke-virtual {p0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_10} :catch_13
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 6796
    goto :goto_1c

    .line 6790
    .end local v0    # "attempts":I
    .end local p0    # "this":Lcom/android/server/audio/AudioService$LoadSoundEffectReply;
    :catchall_11
    move-exception p1

    goto :goto_27

    .line 6794
    .restart local v0    # "attempts":I
    :catch_13
    move-exception p1

    .line 6795
    .local p1, "e":Ljava/lang/InterruptedException;
    :try_start_14
    const-string v1, "AS.AudioService"

    const-string v2, "Interrupted while waiting sound pool loaded."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6796
    nop

    .line 6791
    .end local p1    # "e":Ljava/lang/InterruptedException;
    :goto_1c
    move p1, v0

    goto :goto_2

    :cond_1e
    move p1, v0

    .line 6798
    .end local v0    # "attempts":I
    .local p1, "attempts":I
    :cond_1f
    iget v0, p0, Lcom/android/server/audio/AudioService$LoadSoundEffectReply;->mStatus:I
    :try_end_21
    .catchall {:try_start_14 .. :try_end_21} :catchall_11

    if-nez v0, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    monitor-exit p0

    return v1

    .line 6790
    .end local p1    # "attempts":I
    :goto_27
    monitor-exit p0

    throw p1
.end method
