.class public final Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;
.super Ljava/lang/Record;
.source "OobInitiatorProtocol.java"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "transitioning",
        "byTechnology"
    }
    componentSignatures = {
        null,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/Map<",
                "Lcom/android/server/ranging/oob/packets/Technology;",
                "Lcom/android/server/ranging/oob/packets/Capabilities;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;,
        Ljava/util/Map;
    }
.end annotation


# instance fields
.field private final byTechnology:Ljava/util/Map;

.field private final transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;


# direct methods
.method public constructor <init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;Ljava/util/Map;)V
    .registers 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    iput-object p2, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public byTechnology()Ljava/util/Map;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology:Ljava/util/Map;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 70
    invoke-custom {p0, p1}, call_site_3("equals", (Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;Ljava/lang/Object;)Z, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;, "transitioning;byTechnology", instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;, instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology:Ljava/util/Map;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 70
    invoke-custom {p0}, call_site_4("hashCode", (Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;)I, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;, "transitioning;byTechnology", instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;, instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology:Ljava/util/Map;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 70
    invoke-custom {p0}, call_site_5("toString", (Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;)Ljava/lang/String;, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;, "transitioning;byTechnology", instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;, instance-get@Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology:Ljava/util/Map;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public transitioning()Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    return-object p0
.end method
