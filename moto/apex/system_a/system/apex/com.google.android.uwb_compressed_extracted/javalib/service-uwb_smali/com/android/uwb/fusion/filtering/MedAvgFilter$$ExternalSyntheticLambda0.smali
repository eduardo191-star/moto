.class public final synthetic Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;


# instance fields
.field public final synthetic f$0:F


# direct methods
.method public synthetic constructor <init>(F)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda0;->f$0:F

    return-void
.end method


# virtual methods
.method public final run(F)F
    .registers 2

    .line 0
    iget p0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda0;->f$0:F

    invoke-static {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->$r8$lambda$t5uuk9g7mBxJWGxlZN39v4ThwzY(FF)F

    move-result p0

    return p0
.end method
