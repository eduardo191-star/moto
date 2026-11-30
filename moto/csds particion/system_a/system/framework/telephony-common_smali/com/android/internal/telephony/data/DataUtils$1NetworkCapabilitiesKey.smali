.class final Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;
.super Ljava/lang/Record;
.source "DataUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/data/DataUtils;->getGroupedNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/flags/FeatureFlags;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NetworkCapabilitiesKey"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "caps",
        "enterpriseIds",
        "transportTypes"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/Set<",
                "Ljava/lang/Integer;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/Set<",
                "Ljava/lang/Integer;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/Set<",
                "Ljava/lang/Integer;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/Set;,
        Ljava/util/Set;,
        Ljava/util/Set;
    }
.end annotation


# instance fields
.field private final blacklist caps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist enterpriseIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist transportTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "caps",
            "enterpriseIds",
            "transportTypes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 404
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->caps:Ljava/util/Set;

    iput-object p2, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->enterpriseIds:Ljava/util/Set;

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->transportTypes:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public blacklist caps()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 404
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->caps:Ljava/util/Set;

    return-object p0
.end method

.method public blacklist enterpriseIds()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 404
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->enterpriseIds:Ljava/util/Set;

    return-object p0
.end method

.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 2

    .line 404
    invoke-custom {p0, p1}, call_site_6("equals", (Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;Ljava/lang/Object;)Z, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;, "caps;enterpriseIds;transportTypes", instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->caps:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->enterpriseIds:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->transportTypes:Ljava/util/Set;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final whitelist test-api hashCode()I
    .registers 1

    .line 404
    invoke-custom {p0}, call_site_7("hashCode", (Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;)I, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;, "caps;enterpriseIds;transportTypes", instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->caps:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->enterpriseIds:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->transportTypes:Ljava/util/Set;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 1

    .line 404
    invoke-custom {p0}, call_site_8("toString", (Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;)Ljava/lang/String;, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;, "caps;enterpriseIds;transportTypes", instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->caps:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->enterpriseIds:Ljava/util/Set;, instance-get@Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->transportTypes:Ljava/util/Set;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public blacklist transportTypes()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 404
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;->transportTypes:Ljava/util/Set;

    return-object p0
.end method
