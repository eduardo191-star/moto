.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;
.super Ljava/lang/Object;
.source "NetworkStatsRecorder.java"

# interfaces
.implements Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoveDataBeforeRewriter"
.end annotation


# instance fields
.field private final mCutoffMills:J

.field private final mTemp:Landroid/net/NetworkStatsCollection;


# direct methods
.method public constructor <init>(Landroid/net/NetworkStatsCollection;J)V
    .registers 4

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 492
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    .line 493
    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mCutoffMills:J

    return-void
.end method


# virtual methods
.method public read(Ljava/io/InputStream;)V
    .registers 4

    .line 503
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v0, p1}, Landroid/net/NetworkStatsCollection;->read(Ljava/io/InputStream;)V

    .line 504
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p1}, Landroid/net/NetworkStatsCollection;->clearDirty()V

    .line 505
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mCutoffMills:J

    invoke-virtual {p1, v0, v1}, Landroid/net/NetworkStatsCollection;->removeHistoryBefore(J)V

    return-void
.end method

.method public reset()V
    .registers 1

    .line 498
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->reset()V

    return-void
.end method

.method public shouldWrite()Z
    .registers 1

    .line 510
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->isDirty()Z

    move-result p0

    return p0
.end method

.method public write(Ljava/io/OutputStream;)V
    .registers 2

    .line 515
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->write(Ljava/io/OutputStream;)V

    return-void
.end method
