.class public final Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "startTime",
        "endTime",
        "lastModifiedTime",
        "value",
        "priority"
    }
    componentSignatures = {
        null,
        null,
        null,
        null,
        null
    }
    componentTypes = {
        Ljava/time/Instant;,
        Ljava/time/Instant;,
        J,
        D,
        I
    }
.end annotation


# instance fields
.field public final endTime:Ljava/time/Instant;

.field public final lastModifiedTime:J

.field public final priority:I

.field public final startTime:Ljava/time/Instant;

.field public final value:D


# direct methods
.method public constructor <init>(Ljava/time/Instant;Ljava/time/Instant;JDI)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 7
    .line 8
    iput-wide p3, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J

    .line 9
    .line 10
    iput-wide p5, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D

    .line 11
    .line 12
    iput p7, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_26("equals", (Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;, "startTime;endTime;lastModifiedTime;value;priority", instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_27("hashCode", (Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;)I, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;, "startTime;endTime;lastModifiedTime;value;priority", instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_28("toString", (Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;)Ljava/lang/String;, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;, "startTime;endTime;lastModifiedTime;value;priority", instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D, instance-get@Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
