.class public final Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;
.super Ljava/lang/Object;
.source "InternalExternalRecordConverter.java"


# static fields
.field private static volatile blacklist sInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;


# instance fields
.field private final blacklist mRecordIdToInternalRecordClassMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    nop

    .line 49
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToInternalRecordClassMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->mRecordIdToInternalRecordClassMap:Ljava/util/Map;

    .line 50
    return-void
.end method

.method public static declared-synchronized blacklist getInstance()Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;
    .registers 2

    const-class v0, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    monitor-enter v0

    .line 54
    :try_start_3
    sget-object v1, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->sInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    if-nez v1, :cond_e

    .line 55
    new-instance v1, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;-><init>()V

    sput-object v1, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->sInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    .line 58
    :cond_e
    sget-object v1, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->sInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    .line 53
    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method


# virtual methods
.method public blacklist getExternalRecords(Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;)",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation

    .line 81
    .local p1, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 83
    .local v0, "externalRecordList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 85
    .local v2, "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    :try_start_19
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/Record;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_20} :catch_21

    .line 91
    goto :goto_30

    .line 86
    :catch_21
    move-exception v3

    .line 87
    .local v3, "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 88
    .local v4, "message":Ljava/lang/String;
    if-eqz v4, :cond_31

    const-string v5, "Unknown Intdef value"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_31

    .line 92
    .end local v2    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    .end local v3    # "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    .end local v4    # "message":Ljava/lang/String;
    :goto_30
    goto :goto_d

    .line 89
    .restart local v2    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    .restart local v3    # "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    .restart local v4    # "message":Ljava/lang/String;
    :cond_31
    throw v3

    .line 94
    .end local v2    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    .end local v3    # "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    .end local v4    # "message":Ljava/lang/String;
    :cond_32
    return-object v0
.end method

.method public blacklist newInternalRecord(Landroid/os/Parcel;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 7
    .param p1, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;"
        }
    .end annotation

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 65
    .local v0, "type":I
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->mRecordIdToInternalRecordClassMap:Ljava/util/Map;

    .line 66
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 67
    .local v1, "recordClass":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    const/4 v2, 0x1

    :try_start_14
    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/os/Parcel;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/RecordInternal;
    :try_end_29
    .catch Ljava/lang/InstantiationException; {:try_start_14 .. :try_end_29} :catch_2a
    .catch Ljava/lang/IllegalAccessException; {:try_start_14 .. :try_end_29} :catch_2a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_14 .. :try_end_29} :catch_2a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_14 .. :try_end_29} :catch_2a

    return-object v2

    .line 70
    :catch_2a
    move-exception v2

    .line 74
    .local v2, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method
