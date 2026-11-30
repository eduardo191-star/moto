.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;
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
    name = "RemoveUidRewriter"
.end annotation


# instance fields
.field private final mTemp:Landroid/net/NetworkStatsCollection;

.field private final mUids:[I


# direct methods
.method public constructor <init>(Landroid/net/NetworkStatsCollection;[I)V
    .registers 3

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 439
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    .line 440
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mUids:[I

    return-void
.end method


# virtual methods
.method public read(Ljava/io/InputStream;)V
    .registers 3

    .line 450
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v0, p1}, Landroid/net/NetworkStatsCollection;->read(Ljava/io/InputStream;)V

    .line 451
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p1}, Landroid/net/NetworkStatsCollection;->clearDirty()V

    .line 452
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mUids:[I

    invoke-virtual {p1, p0}, Landroid/net/NetworkStatsCollection;->removeUids([I)V

    return-void
.end method

.method public reset()V
    .registers 1

    .line 445
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->reset()V

    return-void
.end method

.method public shouldWrite()Z
    .registers 1

    .line 457
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->isDirty()Z

    move-result p0

    return p0
.end method

.method public write(Ljava/io/OutputStream;)V
    .registers 2

    .line 462
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;->mTemp:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->write(Ljava/io/OutputStream;)V

    return-void
.end method
