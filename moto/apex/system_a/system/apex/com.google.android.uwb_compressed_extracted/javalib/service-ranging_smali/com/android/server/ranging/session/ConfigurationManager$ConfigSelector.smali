.class public abstract Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.super Ljava/lang/Object;
.source "ConfigurationManager.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
.end method

.method public abstract selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
.end method

.method public abstract selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
.end method
