.class public Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static volatile sInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;


# instance fields
.field public final mAllRecordHelpers:Ljava/util/List;

.field public final mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public final mRecordTypeIdToDescriptor:Ljava/util/Map;


# direct methods
.method public constructor <init>(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V
    .registers 3

    .line 66
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors;->getAllInternalDataTypeDescriptors()Ljava/util/List;

    move-result-object v0

    .line 67
    invoke-direct {p0, v0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;-><init>(Ljava/util/List;Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;",
            ">;",
            "Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 5
    .line 6
    new-instance p2, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-direct {p2, v0}, Landroid/util/ArrayMap;-><init>(I)V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mRecordTypeIdToDescriptor:Ljava/util/Map;

    .line 16
    .line 17
    new-instance p2, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 27
    .line 28
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result p2

    .line 36
    if-eqz p2, :cond_40

    .line 37
    .line 38
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    check-cast p2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 43
    .line 44
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mRecordTypeIdToDescriptor:Ljava/util/Map;

    .line 45
    .line 46
    iget v1, p2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordTypeIdentifier:I

    .line 47
    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v0, Landroid/util/ArrayMap;

    .line 53
    .line 54
    invoke-virtual {v0, v1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 58
    .line 59
    iget-object p2, p2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 60
    .line 61
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    goto :goto_1f

    .line 65
    :cond_40
    return-void
.end method

.method public static getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->sInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    if-nez v0, :cond_f

    .line 4
    .line 5
    new-instance v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 6
    .line 7
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;-><init>(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->sInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 15
    .line 16
    :cond_f
    sget-object v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->sInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 17
    .line 18
    return-object v0
.end method

.method public static resetInstanceForTesting()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->sInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mRecordTypeIdToDescriptor:Ljava/util/Map;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast p0, Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 14
    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string v1, "No mapping for "

    .line 18
    .line 19
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-static {p0, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    return-object p0
.end method

.method public final supportsPriority(II)Z
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    if-eq p2, v0, :cond_4

    .line 3
    .line 4
    goto :goto_13

    .line 5
    :cond_4
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    const/4 p1, 0x1

    .line 12
    if-eq p0, p1, :cond_15

    .line 13
    .line 14
    const/4 p2, 0x5

    .line 15
    if-eq p0, p2, :cond_15

    .line 16
    .line 17
    const/4 p2, 0x7

    .line 18
    if-eq p0, p2, :cond_15

    .line 19
    .line 20
    :goto_13
    const/4 p0, 0x0

    .line 21
    return p0

    .line 22
    :cond_15
    return p1
.end method
