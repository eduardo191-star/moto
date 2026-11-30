.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->requestIsAttachEnabledForCarrier(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/lang/Boolean;",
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

    .line 1207
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V
    .registers 5
    .param p1, "exception"    # Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    .line 1215
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->val$callback:Landroid/os/OutcomeReceiver;

    new-instance v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;

    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;->getErrorCode()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;-><init>(I)V

    invoke-interface {v0, v1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 1216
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

    .line 1207
    check-cast p1, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->onError(Landroid/telephony/satellite/SatelliteManager$SatelliteException;)V

    return-void
.end method

.method public onResult(Ljava/lang/Boolean;)V
    .registers 3
    .param p1, "result"    # Ljava/lang/Boolean;

    .line 1210
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-interface {v0, p1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    .line 1211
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

    .line 1207
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;->onResult(Ljava/lang/Boolean;)V

    return-void
.end method
