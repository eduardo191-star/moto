.class Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;
.super Ljava/lang/Object;
.source "NetworkStatsRecorder.java"

# interfaces
.implements Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CombiningRewriter"
.end annotation


# instance fields
.field private final mCollection:Landroid/net/NetworkStatsCollection;


# direct methods
.method public constructor <init>(Landroid/net/NetworkStatsCollection;)V
    .registers 3

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    const-string v0, "missing NetworkStatsCollection"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/net/NetworkStatsCollection;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;->mCollection:Landroid/net/NetworkStatsCollection;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/InputStream;)V
    .registers 2

    .line 416
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;->mCollection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->read(Ljava/io/InputStream;)V

    return-void
.end method

.method public reset()V
    .registers 1

    .line 0
    return-void
.end method

.method public shouldWrite()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public write(Ljava/io/OutputStream;)V
    .registers 2

    .line 426
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;->mCollection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->write(Ljava/io/OutputStream;)V

    return-void
.end method
