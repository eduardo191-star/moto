.class public final Landroid/media/MediaController2$Builder;
.super Ljava/lang/Object;
.source "MediaController2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/MediaController2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private blacklist mCallback:Landroid/media/MediaController2$ControllerCallback;

.field private blacklist mCallbackExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mConnectionHints:Landroid/os/Bundle;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mToken:Landroid/media/Session2Token;


# direct methods
.method public constructor whitelist <init>(Landroid/content/Context;Landroid/media/Session2Token;)V
    .registers 3

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_13

    if-eqz p2, :cond_c

    .line 453
    iput-object p1, p0, Landroid/media/MediaController2$Builder;->mContext:Landroid/content/Context;

    .line 454
    iput-object p2, p0, Landroid/media/MediaController2$Builder;->mToken:Landroid/media/Session2Token;

    return-void

    .line 451
    :cond_c
    const-string p0, "token shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 448
    :cond_13
    const-string p0, "context shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public whitelist build()Landroid/media/MediaController2;
    .registers 8

    .line 510
    iget-object v0, p0, Landroid/media/MediaController2$Builder;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    if-nez v0, :cond_c

    .line 511
    iget-object v0, p0, Landroid/media/MediaController2$Builder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    iput-object v0, p0, Landroid/media/MediaController2$Builder;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 513
    :cond_c
    iget-object v0, p0, Landroid/media/MediaController2$Builder;->mCallback:Landroid/media/MediaController2$ControllerCallback;

    if-nez v0, :cond_17

    .line 514
    new-instance v0, Landroid/media/MediaController2$Builder$1;

    invoke-direct {v0, p0}, Landroid/media/MediaController2$Builder$1;-><init>(Landroid/media/MediaController2$Builder;)V

    iput-object v0, p0, Landroid/media/MediaController2$Builder;->mCallback:Landroid/media/MediaController2$ControllerCallback;

    .line 516
    :cond_17
    iget-object v0, p0, Landroid/media/MediaController2$Builder;->mConnectionHints:Landroid/os/Bundle;

    if-nez v0, :cond_1f

    .line 517
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    iput-object v0, p0, Landroid/media/MediaController2$Builder;->mConnectionHints:Landroid/os/Bundle;

    .line 519
    :cond_1f
    new-instance v1, Landroid/media/MediaController2;

    iget-object v2, p0, Landroid/media/MediaController2$Builder;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/media/MediaController2$Builder;->mToken:Landroid/media/Session2Token;

    iget-object v4, p0, Landroid/media/MediaController2$Builder;->mConnectionHints:Landroid/os/Bundle;

    iget-object v5, p0, Landroid/media/MediaController2$Builder;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    iget-object v6, p0, Landroid/media/MediaController2$Builder;->mCallback:Landroid/media/MediaController2$ControllerCallback;

    invoke-direct/range {v1 .. v6}, Landroid/media/MediaController2;-><init>(Landroid/content/Context;Landroid/media/Session2Token;Landroid/os/Bundle;Ljava/util/concurrent/Executor;Landroid/media/MediaController2$ControllerCallback;)V

    return-object v1
.end method

.method public whitelist setConnectionHints(Landroid/os/Bundle;)Landroid/media/MediaController2$Builder;
    .registers 3

    if-eqz p1, :cond_17

    .line 474
    invoke-static {p1}, Landroid/media/MediaSession2;->hasCustomParcelable(Landroid/os/Bundle;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 478
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, p1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iput-object v0, p0, Landroid/media/MediaController2$Builder;->mConnectionHints:Landroid/os/Bundle;

    return-object p0

    .line 475
    :cond_10
    const-string p0, "connectionHints shouldn\'t contain any custom parcelables"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 472
    :cond_17
    const-string p0, "connectionHints shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public whitelist setControllerCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaController2$ControllerCallback;)Landroid/media/MediaController2$Builder;
    .registers 3

    if-eqz p1, :cond_10

    if-eqz p2, :cond_9

    .line 498
    iput-object p1, p0, Landroid/media/MediaController2$Builder;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 499
    iput-object p2, p0, Landroid/media/MediaController2$Builder;->mCallback:Landroid/media/MediaController2$ControllerCallback;

    return-object p0

    .line 496
    :cond_9
    const-string p0, "callback shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 493
    :cond_10
    const-string p0, "executor shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
