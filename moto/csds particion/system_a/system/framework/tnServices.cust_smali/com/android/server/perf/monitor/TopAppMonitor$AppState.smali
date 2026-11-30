.class public Lcom/android/server/perf/monitor/TopAppMonitor$AppState;
.super Ljava/lang/Object;
.source "TopAppMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/perf/monitor/TopAppMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppState"
.end annotation


# instance fields
.field public isTop:Z

.field public packageName:Ljava/lang/String;

.field public pid:I

.field public userId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IZ)V
    .registers 5
    .param p1, "pid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .param p4, "isTop"    # Z

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p2, p0, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    .line 33
    iput p3, p0, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->userId:I

    .line 34
    iput-boolean p4, p0, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    .line 35
    iput p1, p0, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->pid:I

    .line 36
    return-void
.end method
