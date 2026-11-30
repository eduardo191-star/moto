.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
.super Ljava/lang/Object;
.source "MdnsQueryScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ScheduledQueryTaskArgs"
.end annotation


# instance fields
.field public final config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

.field public final minTtlExpirationTimeWhenScheduled:J

.field public final sessionId:J

.field public final timeToRun:J


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)V
    .registers 8

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    .line 65
    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->timeToRun:J

    .line 66
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->minTtlExpirationTimeWhenScheduled:J

    .line 67
    iput-wide p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    return-void
.end method
