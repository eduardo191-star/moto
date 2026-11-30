.class public Lcom/android/internal/widget/remotecompose/core/TimeVariables;
.super Ljava/lang/Object;
.source "TimeVariables.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist updateTime(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 12
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 29
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v0

    .line 36
    .local v0, "dateTime":Ljava/time/LocalDateTime;
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getDayOfMonth()I

    move-result v1

    .line 37
    .local v1, "month":I
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getHour()I

    move-result v2

    .line 38
    .local v2, "hour":I
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getMinute()I

    move-result v3

    .line 39
    .local v3, "minute":I
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getSecond()I

    move-result v4

    .line 40
    .local v4, "seconds":I
    mul-int/lit8 v5, v2, 0x3c

    add-int/2addr v5, v3

    .line 41
    .local v5, "currentMinute":I
    mul-int/lit8 v6, v3, 0x3c

    add-int/2addr v6, v4

    .line 42
    .local v6, "currentSeconds":I
    int-to-float v7, v6

    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getNano()I

    move-result v8

    int-to-float v8, v8

    const v9, 0x3089705f    # 1.0E-9f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    .line 44
    .local v7, "sec":F
    const/4 v8, 0x1

    invoke-virtual {p1, v8, v7}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 45
    const/4 v8, 0x2

    int-to-float v9, v6

    invoke-virtual {p1, v8, v9}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 46
    const/4 v8, 0x3

    int-to-float v9, v5

    invoke-virtual {p1, v8, v9}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 47
    const/4 v8, 0x4

    int-to-float v9, v2

    invoke-virtual {p1, v8, v9}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 48
    const/16 v8, 0x9

    int-to-float v9, v1

    invoke-virtual {p1, v8, v9}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->loadFloat(IF)V

    .line 50
    return-void
.end method
