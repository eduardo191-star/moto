.class public final synthetic Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Ljava/util/concurrent/LinkedBlockingQueue;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 2
    .line 3
    check-cast p1, Landroid/app/AppOpsManager$HistoricalOps;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_11

    .line 10
    .line 11
    const-string p0, "AppOpLogsHelper"

    .line 12
    .line 13
    const-string p1, "Failed to put historical ops into queue"

    .line 14
    .line 15
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    :cond_11
    return-void
.end method
