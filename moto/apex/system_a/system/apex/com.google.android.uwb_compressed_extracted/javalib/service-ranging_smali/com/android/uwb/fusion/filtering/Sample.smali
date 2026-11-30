.class public Lcom/android/uwb/fusion/filtering/Sample;
.super Ljava/lang/Object;
.source "Sample.java"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public fom:D

.field public timeMs:J

.field public value:F


# direct methods
.method constructor <init>(FJD)V
    .registers 6

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    .line 44
    iput-wide p2, p0, Lcom/android/uwb/fusion/filtering/Sample;->timeMs:J

    .line 45
    iput-wide p4, p0, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/uwb/fusion/filtering/Sample;)I
    .registers 2

    .line 57
    iget p0, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    iget p1, p1, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 23
    check-cast p1, Lcom/android/uwb/fusion/filtering/Sample;

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/filtering/Sample;->compareTo(Lcom/android/uwb/fusion/filtering/Sample;)I

    move-result p0

    return p0
.end method
