.class public interface abstract Lcom/android/uwb/fusion/filtering/IFilter;
.super Ljava/lang/Object;
.source "IFilter.java"


# virtual methods
.method public abstract add(FJD)V
.end method

.method public abstract compensate(F)V
.end method

.method public abstract getResult()Lcom/android/uwb/fusion/filtering/Sample;
.end method

.method public getResult(J)Lcom/android/uwb/fusion/filtering/Sample;
    .registers 3

    .line 63
    invoke-interface {p0}, Lcom/android/uwb/fusion/filtering/IFilter;->getResult()Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p0

    return-object p0
.end method
