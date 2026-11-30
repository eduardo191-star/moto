.class public Lcom/android/server/ranging/session/ConfigurationManager;
.super Ljava/lang/Object;
.source "ConfigurationManager.java"


# instance fields
.field private final mConfigSelectors:Ljava/util/Map;

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;

.field private final mSessionHandle:Landroid/ranging/SessionHandle;


# direct methods
.method public static synthetic $r8$lambda$tR854eGztnojZKFhGJnvLYh5ENs(Lcom/android/server/ranging/session/ConfigurationManager;Lcom/android/server/ranging/RangingTechnology;)Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/ConfigurationManager;->lambda$addPeerCapabilities$0(Lcom/android/server/ranging/RangingTechnology;)Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Lcom/android/server/ranging/RangingInjector;)V
    .registers 7

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/android/server/ranging/RangingTechnology;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    .line 117
    iput-object p1, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 118
    iput-object p2, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 119
    iput-object p3, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 120
    iput-object p4, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mInjector:Lcom/android/server/ranging/RangingInjector;

    return-void
.end method

.method private synthetic lambda$addPeerCapabilities$0(Lcom/android/server/ranging/RangingTechnology;)Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
    .registers 5

    .line 137
    iget-object v0, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mInjector:Lcom/android/server/ranging/RangingInjector;

    iget-object v1, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mSessionHandle:Landroid/ranging/SessionHandle;

    iget-object v2, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object p0, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v0, p1, v1, v2, p0}, Lcom/android/server/ranging/RangingInjector;->createConfigSelector(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;)Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Ljava/util/Map;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 9

    .line 127
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 133
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/oob/packets/Technology;

    .line 134
    iget-object v2, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    .line 136
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/Technology;->toByte()B

    move-result v3

    invoke-static {v3}, Lcom/android/server/ranging/RangingTechnology;->fromByte(B)Lcom/android/server/ranging/RangingTechnology;

    move-result-object v3

    new-instance v4, Lcom/android/server/ranging/session/ConfigurationManager$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/android/server/ranging/session/ConfigurationManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/session/ConfigurationManager;)V

    .line 135
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;

    .line 139
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {v2, p1, v1, p3}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;->addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V

    goto :goto_e

    :cond_39
    return-void

    .line 128
    :cond_3a
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed to find any technologies to use with "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method getLocalConfigs(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 6

    .line 146
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;-><init>()V

    .line 147
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/RangingTechnology;

    .line 148
    iget-object v3, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 149
    iget-object v3, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;

    .line 150
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-virtual {v3, v2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;->selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 149
    invoke-virtual {v0, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->addAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto :goto_d

    .line 153
    :cond_37
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method getRemoteConfigs(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 6

    .line 159
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;-><init>()V

    .line 160
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingTechnology;

    .line 161
    iget-object v2, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 162
    iget-object v2, p0, Lcom/android/server/ranging/session/ConfigurationManager;->mConfigSelectors:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;

    invoke-virtual {v1, p1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;->selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto :goto_9

    .line 165
    :cond_2d
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method
