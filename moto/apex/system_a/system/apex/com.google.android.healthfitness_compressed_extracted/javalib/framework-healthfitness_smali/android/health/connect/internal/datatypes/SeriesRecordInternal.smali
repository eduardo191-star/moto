.class public abstract Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "SeriesRecordInternal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/health/connect/datatypes/IntervalRecord;",
        "U:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 34
    .local p0, "this":Landroid/health/connect/internal/datatypes/SeriesRecordInternal;, "Landroid/health/connect/internal/datatypes/SeriesRecordInternal<TT;TU;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 35
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 38
    .local p0, "this":Landroid/health/connect/internal/datatypes/SeriesRecordInternal;, "Landroid/health/connect/internal/datatypes/SeriesRecordInternal<TT;TU;>;"
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 39
    return-void
.end method


# virtual methods
.method public abstract blacklist getSamples()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;",
            ">;"
        }
    .end annotation
.end method
