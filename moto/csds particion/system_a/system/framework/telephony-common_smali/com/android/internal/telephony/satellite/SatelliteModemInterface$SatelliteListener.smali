.class Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;
.super Landroid/telephony/satellite/stub/ISatelliteListener$Stub;
.source "SatelliteModemInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SatelliteListener"
.end annotation


# instance fields
.field private final blacklist mIsDemoListener:Z

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-direct {p0}, Landroid/telephony/satellite/stub/ISatelliteListener$Stub;-><init>()V

    .line 112
    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->mIsDemoListener:Z

    return-void
.end method

.method private blacklist notifyModemStateChanged(I)Z
    .registers 3

    .line 206
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->notifyResultIfExpectedListener()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_8

    return v0

    :cond_8
    const/4 p0, 0x4

    if-eq p1, p0, :cond_10

    const/4 p0, 0x5

    if-ne p1, p0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :cond_10
    :goto_10
    return v0
.end method

.method private blacklist notifyResultIfExpectedListener()Z
    .registers 2

    .line 202
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->mIsDemoListener:Z

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isDemoModeEnabled()Z

    move-result p0

    if-ne v0, p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method


# virtual methods
.method public blacklist onNtnSignalStrengthChanged(Landroid/telephony/satellite/stub/NtnSignalStrength;)V
    .registers 3

    .line 176
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->notifyResultIfExpectedListener()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 177
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmNtnSignalStrengthChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    .line 178
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->fromNtnSignalStrength(Landroid/telephony/satellite/stub/NtnSignalStrength;)Landroid/telephony/satellite/NtnSignalStrength;

    move-result-object p1

    .line 177
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    :cond_13
    return-void
.end method

.method public blacklist onPendingDatagrams()V
    .registers 3

    .line 132
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->notifyResultIfExpectedListener()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 133
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const-string v1, "onPendingDatagrams"

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Ljava/lang/String;)V

    .line 134
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmPendingDatagramsRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    :cond_17
    return-void
.end method

.method public blacklist onRegistrationFailure(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public blacklist onSatelliteCapabilitiesChanged(Landroid/telephony/satellite/stub/SatelliteCapabilities;)V
    .registers 2

    .line 185
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteCapabilitiesChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    .line 186
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->fromSatelliteCapabilities(Landroid/telephony/satellite/stub/SatelliteCapabilities;)Landroid/telephony/satellite/SatelliteCapabilities;

    move-result-object p1

    .line 185
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onSatelliteDatagramReceived(Landroid/telephony/satellite/stub/SatelliteDatagram;I)V
    .registers 6

    .line 123
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->notifyResultIfExpectedListener()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 124
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSatelliteDatagramReceived: pendingCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Ljava/lang/String;)V

    .line 125
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteDatagramsReceivedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    new-instance v0, Landroid/util/Pair;

    .line 126
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->fromSatelliteDatagram(Landroid/telephony/satellite/stub/SatelliteDatagram;)Landroid/telephony/satellite/SatelliteDatagram;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 125
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    :cond_32
    return-void
.end method

.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 4

    .line 147
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->notifyModemStateChanged(I)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 148
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteModemStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object v0

    .line 149
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->fromSatelliteModemState(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 148
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    if-eqz p1, :cond_23

    const/4 v0, 0x1

    if-eq p1, v0, :cond_21

    const/4 v1, 0x2

    if-eq p1, v1, :cond_24

    const/4 v0, -0x1

    goto :goto_24

    :cond_21
    const/4 v0, 0x4

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 169
    :cond_24
    :goto_24
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmDatagramTransferStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    :cond_31
    return-void
.end method

.method public blacklist onSatellitePositionChanged(Landroid/telephony/satellite/stub/PointingInfo;)V
    .registers 2

    .line 141
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatellitePositionInfoChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    .line 142
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->fromPointingInfo(Landroid/telephony/satellite/stub/PointingInfo;)Landroid/telephony/satellite/PointingInfo;

    move-result-object p1

    .line 141
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onSatelliteProvisionStateChanged(Z)V
    .registers 2

    .line 117
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteProvisionStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onSatelliteSupportedStateChanged(Z)V
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;->this$0:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->-$$Nest$fgetmSatelliteSupportedStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    return-void
.end method
