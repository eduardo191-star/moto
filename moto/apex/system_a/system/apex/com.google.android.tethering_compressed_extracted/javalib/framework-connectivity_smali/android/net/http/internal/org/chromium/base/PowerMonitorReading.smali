.class public Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;
.super Ljava/lang/Object;
.source "PowerMonitorReading.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation


# instance fields
.field private final blacklist mConsumer:Ljava/lang/String;

.field private final blacklist mTotalEnergy:J


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;J)V
    .registers 4
    .param p1, "consumer"    # Ljava/lang/String;
    .param p2, "totalEnergy"    # J

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;->mConsumer:Ljava/lang/String;

    .line 22
    iput-wide p2, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;->mTotalEnergy:J

    .line 23
    return-void
.end method


# virtual methods
.method public blacklist getConsumer()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;->mConsumer:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTotalEnergy()J
    .registers 3

    .line 32
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;->mTotalEnergy:J

    return-wide v0
.end method
