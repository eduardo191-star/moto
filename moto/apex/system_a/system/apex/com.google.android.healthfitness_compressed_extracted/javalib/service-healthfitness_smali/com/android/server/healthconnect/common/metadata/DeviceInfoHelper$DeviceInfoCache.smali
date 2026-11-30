.class public final Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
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
        "idToDevice",
        "deviceToRowId",
        "deviceIdToDeviceType"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/concurrent/ConcurrentHashMap<",
                "Ljava/lang/Long;",
                "Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/concurrent/ConcurrentHashMap<",
                "Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;",
                "Ljava/lang/Long;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/concurrent/ConcurrentHashMap<",
                "Ljava/lang/String;",
                "Ljava/lang/Integer;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/concurrent/ConcurrentHashMap;,
        Ljava/util/concurrent/ConcurrentHashMap;,
        Ljava/util/concurrent/ConcurrentHashMap;
    }
.end annotation


# instance fields
.field public final deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;

.field public final deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;

.field public final idToDevice:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->idToDevice:Ljava/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_8("equals", (Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;, "idToDevice;deviceToRowId;deviceIdToDeviceType", instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->idToDevice:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_9("hashCode", (Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;)I, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;, "idToDevice;deviceToRowId;deviceIdToDeviceType", instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->idToDevice:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_10("toString", (Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;)Ljava/lang/String;, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;, "idToDevice;deviceToRowId;deviceIdToDeviceType", instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->idToDevice:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;, instance-get@Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
