.class Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;
.super Ljava/lang/Object;
.source "EmergencyStateTracker.java"

# interfaces
.implements Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->turnOnRadioAndSwitchDds(Lcom/android/internal/telephony/Phone;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

.field final synthetic blacklist val$emergencyType:I

.field final synthetic blacklist val$expectedConnection:Landroid/telecom/Connection;

.field final synthetic blacklist val$phone:Lcom/android/internal/telephony/Phone;

.field final synthetic blacklist val$phoneForEmergency:Lcom/android/internal/telephony/Phone;

.field final synthetic blacklist val$satelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

.field final synthetic blacklist val$waitForInServiceTimeout:I


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/satellite/SatelliteController;ILandroid/telecom/Connection;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;I)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1613
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$satelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    iput p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$emergencyType:I

    iput-object p4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    iput-object p5, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$phone:Lcom/android/internal/telephony/Phone;

    iput-object p6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$phoneForEmergency:Lcom/android/internal/telephony/Phone;

    iput p7, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$waitForInServiceTimeout:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist isOkToCall(Lcom/android/internal/telephony/Phone;IZ)Z
    .registers 5

    .line 1638
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmOngoingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/telecom/Connection;

    move-result-object p2

    iget-object p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_31

    .line 1639
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "isOkToCall "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    .line 1640
    invoke-virtual {p0}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " canceled."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1639
    const-string p1, "EmergencyStateTracker"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p3

    .line 1644
    :cond_31
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$phoneForEmergency:Lcom/android/internal/telephony/Phone;

    const/4 v0, 0x0

    if-ne p1, p2, :cond_41

    iget p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$waitForInServiceTimeout:I

    if-lez p2, :cond_41

    .line 1646
    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smisNetworkRegistered(Lcom/android/internal/telephony/Phone;)Z

    move-result p2

    if-nez p2, :cond_41

    return v0

    .line 1649
    :cond_41
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/ServiceStateTracker;->isRadioOn()Z

    move-result p1

    if-eqz p1, :cond_54

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$satelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 1650
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result p0

    if-nez p0, :cond_54

    goto :goto_55

    :cond_54
    move p3, v0

    :goto_55
    return p3
.end method

.method public blacklist onComplete(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V
    .registers 4

    .line 1616
    const-string p1, "EmergencyStateTracker"

    if-nez p2, :cond_2a

    .line 1617
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$satelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result p2

    if-eqz p2, :cond_1b

    .line 1619
    const-string p2, "Failed to turn off satellite modem."

    invoke-static {p1, p2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1620
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$emergencyType:I

    const/16 p2, 0x52

    invoke-static {p1, p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V

    goto :goto_61

    .line 1623
    :cond_1b
    const-string p2, "Failed to turn on radio."

    invoke-static {p1, p2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1624
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$emergencyType:I

    const/16 p2, 0x11

    invoke-static {p1, p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V

    goto :goto_61

    .line 1627
    :cond_2a
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmOngoingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/telecom/Connection;

    move-result-object p2

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_58

    .line 1628
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onComplete "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    .line 1629
    invoke-virtual {p0}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " canceled."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1628
    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1632
    :cond_58
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$phone:Lcom/android/internal/telephony/Phone;

    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$emergencyType:I

    invoke-static {p1, p2, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mswitchDdsAndSetEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V

    :goto_61
    return-void
.end method

.method public blacklist onTimeout(Lcom/android/internal/telephony/Phone;IZ)Z
    .registers 4

    .line 1655
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmOngoingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/telecom/Connection;

    move-result-object p2

    iget-object p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_31

    .line 1656
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onTimeout "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$expectedConnection:Landroid/telecom/Connection;

    .line 1657
    invoke-virtual {p0}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " canceled."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1656
    const-string p1, "EmergencyStateTracker"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p3

    .line 1661
    :cond_31
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/ServiceStateTracker;->isRadioOn()Z

    move-result p1

    if-eqz p1, :cond_44

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;->val$satelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 1662
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result p0

    if-nez p0, :cond_44

    goto :goto_45

    :cond_44
    const/4 p3, 0x0

    :goto_45
    return p3
.end method
