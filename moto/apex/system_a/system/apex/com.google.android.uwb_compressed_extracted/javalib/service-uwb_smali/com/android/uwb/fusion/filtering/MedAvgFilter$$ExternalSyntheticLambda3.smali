.class public final synthetic Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;


# direct methods
.method public synthetic constructor <init>(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda3;->f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda3;->f$0:Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;

    check-cast p1, Lcom/android/uwb/fusion/filtering/Sample;

    invoke-static {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->$r8$lambda$5IoJDdPMWkVCRdIicg3S8o2LHFo(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;Lcom/android/uwb/fusion/filtering/Sample;)V

    return-void
.end method
