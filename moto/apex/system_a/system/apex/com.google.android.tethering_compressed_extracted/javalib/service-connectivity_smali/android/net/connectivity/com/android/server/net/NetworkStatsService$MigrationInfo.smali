.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MigrationInfo"
.end annotation


# instance fields
.field public collection:Landroid/net/NetworkStatsCollection;

.field public imported:Z

.field public final recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V
    .registers 2

    .line 1252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1253
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    const/4 p1, 0x0

    .line 1254
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;

    const/4 p1, 0x0

    .line 1255
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->imported:Z

    return-void
.end method
