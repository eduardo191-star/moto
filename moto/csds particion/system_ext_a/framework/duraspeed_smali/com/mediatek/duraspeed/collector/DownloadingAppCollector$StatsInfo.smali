.class public Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StatsInfo"
.end annotation


# instance fields
.field public a:I

.field public b:J

.field public c:J

.field final synthetic d:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;


# direct methods
.method public constructor <init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->d:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
