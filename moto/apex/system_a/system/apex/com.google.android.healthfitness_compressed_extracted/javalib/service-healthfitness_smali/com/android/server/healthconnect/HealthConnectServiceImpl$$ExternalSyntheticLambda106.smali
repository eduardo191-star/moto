.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/IntFunction;


# instance fields
.field public synthetic f$0:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda106;->f$0:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getAggregationTypeFor(I)Landroid/health/connect/datatypes/AggregationType;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
