.class public final Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "timeStamp",
        "operationType",
        "recordType",
        "recordIdList"
    }
    componentSignatures = {
        null,
        null,
        null,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Ljava/util/UUID;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/time/Instant;,
        I,
        I,
        Ljava/util/List;
    }
.end annotation


# instance fields
.field public final operationType:I

.field public final recordIdList:Ljava/util/List;

.field public final recordType:I

.field public final timeStamp:Ljava/time/Instant;


# direct methods
.method public constructor <init>(Ljava/time/Instant;IILjava/util/List;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->timeStamp:Ljava/time/Instant;

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->operationType:I

    .line 7
    .line 8
    iput p3, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordType:I

    .line 9
    .line 10
    iput-object p4, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordIdList:Ljava/util/List;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final count()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordIdList:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_3("equals", (Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;, "timeStamp;operationType;recordType;recordIdList", instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->timeStamp:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->operationType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordIdList:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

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
    invoke-custom {p0}, call_site_4("hashCode", (Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;)I, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;, "timeStamp;operationType;recordType;recordIdList", instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->timeStamp:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->operationType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordIdList:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final operationType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->operationType:I

    .line 2
    .line 3
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_5("toString", (Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;)Ljava/lang/String;, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;, "timeStamp;operationType;recordType;recordIdList", instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->timeStamp:Ljava/time/Instant;, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->operationType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->recordIdList:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
