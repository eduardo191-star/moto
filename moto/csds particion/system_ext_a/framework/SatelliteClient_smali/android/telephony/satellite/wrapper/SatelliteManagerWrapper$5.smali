.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->requestCapabilities(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/telephony/satellite/SatelliteCapabilities;",
        "Landroid/telephony/satellite/SatelliteManager$SatelliteException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/os/OutcomeReceiver;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V
    .registers 3
    .param p1, "this$0"    # Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 591
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V
    .registers 5
    .param p1, "exception"    # Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    .line 604
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;

    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;->getErrorCode()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;-><init>(I)V

    invoke-interface {v0, v1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 605
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 591
    check-cast p1, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V

    return-void
.end method

.method public onResult(Landroid/telephony/satellite/SatelliteCapabilities;)V
    .registers 9
    .param p1, "result"    # Landroid/telephony/satellite/SatelliteCapabilities;

    .line 594
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v1, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;

    .line 596
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteCapabilities;->getSupportedRadioTechnologies()Ljava/util/Set;

    move-result-object v2

    .line 597
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteCapabilities;->isPointingRequired()Z

    move-result v3

    .line 598
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteCapabilities;->getMaxBytesPerOutgoingDatagram()I

    move-result v4

    iget-object v5, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    .line 599
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteCapabilities;->getAntennaPositionMap()Ljava/util/Map;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->-$$Nest$mtransformToAntennaPositionWrapperMap(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;-><init>(Ljava/util/Set;ZILjava/util/Map;)V

    .line 594
    invoke-interface {v0, v1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 600
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 591
    check-cast p1, Landroid/telephony/satellite/SatelliteCapabilities;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;->onResult(Landroid/telephony/satellite/SatelliteCapabilities;)V

    return-void
.end method
