.class Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;
.super Ljava/lang/Object;
.source "ConcreteClientModeManager.java"


# instance fields
.field public final modeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

.field public final requestorWs:Landroid/os/WorkSource;

.field public final role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 3

    const/4 v0, 0x0

    .line 569
    invoke-direct {p0, p1, v0, v0}, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;-><init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V
    .registers 4

    .line 573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 574
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 575
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    .line 576
    iput-object p3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->modeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Role: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", RequestorWs: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ModeListener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->modeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
