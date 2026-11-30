.class Landroid/net/http/internal/org/chromium/base/PowerMonitor$2;
.super Ljava/lang/Object;
.source "PowerMonitor.java"

# interfaces
.implements Landroid/os/PowerManager$OnThermalStatusChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/base/PowerMonitor;->createInternal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onThermalStatusChanged(I)V
    .registers 3
    .param p1, "status"    # I

    .line 118
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitorJni;->get()Landroid/net/http/internal/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$Natives;->onThermalStatusChanged(I)V

    .line 119
    return-void
.end method
