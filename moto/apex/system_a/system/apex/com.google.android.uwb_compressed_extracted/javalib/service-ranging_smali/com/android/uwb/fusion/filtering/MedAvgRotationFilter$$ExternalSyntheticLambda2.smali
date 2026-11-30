.class public final synthetic Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;


# direct methods
.method public synthetic constructor <init>(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda2;->f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;

    return-void
.end method


# virtual methods
.method public final run(F)F
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda2;->f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;

    invoke-static {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;->$r8$lambda$s2NcApbRQ84sP5pLhV3fk6laC2g(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;F)F

    move-result p0

    return p0
.end method
