.class public final synthetic Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToDoubleFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsDouble(Ljava/lang/Object;)D
    .registers 2

    .line 0
    check-cast p1, Lcom/android/uwb/fusion/filtering/Sample;

    invoke-static {p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->$r8$lambda$U-oVFSwqDVCY-wSxv_ELI8QFjxQ(Lcom/android/uwb/fusion/filtering/Sample;)D

    move-result-wide p0

    return-wide p0
.end method
