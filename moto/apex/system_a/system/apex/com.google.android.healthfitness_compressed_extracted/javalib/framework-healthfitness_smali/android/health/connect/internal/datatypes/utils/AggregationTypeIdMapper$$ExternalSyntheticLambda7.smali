.class public final synthetic Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final blacklist readData(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->lambda$addTemperatureDeltaIdsToAggregateResultMap$2(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
