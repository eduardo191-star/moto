.class public Lcom/android/server/ranging/telemetry/TelemetryManager;
.super Ljava/lang/Object;
.source "TelemetryManager.java"


# instance fields
.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mLoggers:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 34
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mLoggers:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method


# virtual methods
.method public getLogger(Landroid/ranging/SessionHandle;)Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;
    .registers 2

    .line 48
    iget-object p0, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mLoggers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    return-object p0
.end method

.method public registerLogger(Landroid/ranging/SessionHandle;IILandroid/content/AttributionSource;)V
    .registers 12

    .line 43
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mLoggers:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    iget-object v6, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mInjector:Lcom/android/server/ranging/RangingInjector;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;-><init>(Landroid/ranging/SessionHandle;IILandroid/content/AttributionSource;Lcom/android/server/ranging/RangingInjector;)V

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public unregisterLogger(Landroid/ranging/SessionHandle;)V
    .registers 2

    .line 52
    iget-object p0, p0, Lcom/android/server/ranging/telemetry/TelemetryManager;->mLoggers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
