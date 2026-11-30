.class public Lcom/android/server/wifi/DefaultClientModeManager;
.super Ljava/lang/Object;
.source "DefaultClientModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManager;
.implements Lcom/android/server/wifi/ClientModeDefaults;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 0
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public getId()J
    .registers 3

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 32
    invoke-virtual {p0}, Lcom/android/server/wifi/DefaultClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method public getRequestorWs()Landroid/os/WorkSource;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 32
    invoke-virtual {p0}, Lcom/android/server/wifi/DefaultClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedFeaturesBitSet()Ljava/util/BitSet;
    .registers 1

    .line 87
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    return-object p0
.end method

.method public isWifiStandardSupported(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public stop()V
    .registers 1

    .line 38
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DefaultClientModeManager{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/DefaultClientModeManager;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " iface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    invoke-virtual {p0}, Lcom/android/server/wifi/DefaultClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " role="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {p0}, Lcom/android/server/wifi/DefaultClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
