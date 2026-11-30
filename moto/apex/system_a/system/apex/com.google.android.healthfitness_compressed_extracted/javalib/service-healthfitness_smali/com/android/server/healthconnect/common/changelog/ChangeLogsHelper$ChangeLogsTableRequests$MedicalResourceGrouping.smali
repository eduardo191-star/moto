.class public final Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;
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
        "resourceType",
        "appId",
        "medicalDataSourceId"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        I,
        J,
        Ljava/lang/String;
    }
.end annotation


# instance fields
.field public final appId:J

.field public final medicalDataSourceId:Ljava/lang/String;

.field public final resourceType:I


# direct methods
.method public constructor <init>(IJLjava/lang/String;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J

    .line 7
    .line 8
    iput-object p4, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    instance-of v0, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;

    .line 2
    .line 3
    if-eqz v0, :cond_20

    .line 4
    .line 5
    check-cast p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;

    .line 6
    .line 7
    iget-wide v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J

    .line 8
    .line 9
    iget-wide v2, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J

    .line 10
    .line 11
    cmp-long v0, v0, v2

    .line 12
    .line 13
    if-nez v0, :cond_20

    .line 14
    .line 15
    iget v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I

    .line 16
    .line 17
    iget v1, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I

    .line 18
    .line 19
    if-ne v0, v1, :cond_20

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;

    .line 22
    .line 23
    iget-object p1, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_20

    .line 30
    .line 31
    const/4 p0, 0x1

    .line 32
    return p0

    .line 33
    :cond_20
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public final hashCode()I
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-wide v1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J

    .line 8
    .line 9
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;

    .line 14
    .line 15
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_6("toString", (Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;)Ljava/lang/String;, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;, "resourceType;appId;medicalDataSourceId", instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J, instance-get@Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
