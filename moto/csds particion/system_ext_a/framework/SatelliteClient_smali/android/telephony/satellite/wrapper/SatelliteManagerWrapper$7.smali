.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/satellite/SatelliteProvisionStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->registerForProvisionStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;)V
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

    .line 715
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSatelliteProvisionStateChanged(Z)V
    .registers 3
    .param p1, "provisioned"    # Z

    .line 718
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;

    invoke-interface {v0, p1}, Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;->onSatelliteProvisionStateChanged(Z)V

    .line 719
    return-void
.end method
