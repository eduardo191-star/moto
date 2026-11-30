.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/satellite/NtnSignalStrengthCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->registerForNtnSignalStrengthChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;)V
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

    .line 986
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;->val$callback:Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrength;)V
    .registers 5
    .param p1, "ntnSignalStrength"    # Landroid/telephony/satellite/NtnSignalStrength;

    .line 989
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;->val$callback:Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;

    new-instance v1, Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;

    .line 990
    invoke-virtual {p1}, Landroid/telephony/satellite/NtnSignalStrength;->getLevel()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;-><init>(I)V

    .line 989
    invoke-interface {v0, v1}, Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;->onNtnSignalStrengthChanged(Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;)V

    .line 991
    return-void
.end method
