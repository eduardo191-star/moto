.class public final synthetic Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/ranging/RangingData$Builder;

.field public final synthetic f$1:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;


# direct methods
.method public synthetic constructor <init>(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;->f$0:Landroid/ranging/RangingData$Builder;

    iput-object p2, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;->f$1:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;->f$0:Landroid/ranging/RangingData$Builder;

    iget-object p0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;->f$1:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    check-cast p1, Landroid/ranging/RangingMeasurement;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->$r8$lambda$EzT3AvtXX8ypnmzbXSyGed1dzWU(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Landroid/ranging/RangingMeasurement;)V

    return-void
.end method
