.class Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;
.super Ljava/lang/Object;
.source "PowerMonitor.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/base/PowerMonitor;->getTotalEnergyConsumed()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TotalEnergyReceiver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/os/PowerMonitorReadings;",
        "Ljava/lang/RuntimeException;",
        ">;"
    }
.end annotation


# instance fields
.field private final blacklist mTotalEnergyConsumed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic blacklist val$ready:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor blacklist <init>(Ljava/util/concurrent/CountDownLatch;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->val$ready:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->mTotalEnergyConsumed:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public blacklist getTotalEnergyConsumed()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;",
            ">;"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->mTotalEnergyConsumed:Ljava/util/List;

    return-object v0
.end method

.method public blacklist onResult(Landroid/os/PowerMonitorReadings;)V
    .registers 9
    .param p1, "readings"    # Landroid/os/PowerMonitorReadings;

    .line 219
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnBackgroundThread()V

    .line 221
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->-$$Nest$sfgetsPowerMonitors()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerMonitor;

    .line 222
    .local v1, "monitor":Landroid/os/PowerMonitor;
    invoke-virtual {p1, v1}, Landroid/os/PowerMonitorReadings;->getConsumedEnergy(Landroid/os/PowerMonitor;)J

    move-result-wide v2

    .line 223
    .local v2, "consumed":J
    const-wide/16 v4, -0x1

    cmp-long v4, v2, v4

    if-eqz v4, :cond_2f

    .line 224
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->mTotalEnergyConsumed:Ljava/util/List;

    new-instance v5, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;

    .line 225
    invoke-virtual {v1}, Landroid/os/PowerMonitor;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v2, v3}, Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;-><init>(Ljava/lang/String;J)V

    .line 224
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    .end local v1    # "monitor":Landroid/os/PowerMonitor;
    .end local v2    # "consumed":J
    :cond_2f
    goto :goto_b

    .line 228
    :cond_30
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->val$ready:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 229
    return-void
.end method

.method public bridge synthetic whitelist onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 213
    check-cast p1, Landroid/os/PowerMonitorReadings;

    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->onResult(Landroid/os/PowerMonitorReadings;)V

    return-void
.end method
