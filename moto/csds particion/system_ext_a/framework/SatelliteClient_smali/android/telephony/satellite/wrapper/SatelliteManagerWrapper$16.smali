.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/satellite/SatelliteSupportedStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->registerForSupportedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;)V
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

    .line 1295
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSatelliteSupportedStateChanged(Z)V
    .registers 3
    .param p1, "supported"    # Z

    .line 1298
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;

    invoke-interface {v0, p1}, Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;->onSatelliteSupportedStateChanged(Z)V

    .line 1299
    return-void
.end method
