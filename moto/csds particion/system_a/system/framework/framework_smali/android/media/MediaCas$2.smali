.class Landroid/media/MediaCas$2;
.super Ljava/lang/Object;
.source "MediaCas.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/MediaCas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist serviceDied(J)V
    .registers 5
    .param p1, "cookie"    # J

    .line 314
    const-wide/16 v0, 0x18a

    cmp-long v0, p1, v0

    if-nez v0, :cond_14

    .line 315
    invoke-static {}, Landroid/media/MediaCas;->-$$Nest$sfgetsHidlLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 316
    const/4 v1, 0x0

    :try_start_c
    invoke-static {v1}, Landroid/media/MediaCas;->-$$Nest$sfputsServiceHidl(Landroid/hardware/cas/V1_0/IMediaCasService;)V

    .line 317
    monitor-exit v0

    goto :goto_14

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_11

    throw v1

    .line 319
    :cond_14
    :goto_14
    return-void
.end method
