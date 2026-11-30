.class public abstract Lcom/android/server/healthconnect/injector/HealthConnectInjector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;


# direct methods
.method public static resetInstanceForTest()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public abstract getDataQualityTelemetryJobScheduler()Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;
.end method
