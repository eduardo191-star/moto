.class public final synthetic Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public synthetic f$0:Ljava/util/Set;


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_14

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_22

    .line 20
    .line 21
    :cond_14
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    if-eqz p0, :cond_24

    .line 34
    .line 35
    :cond_22
    const/4 p0, 0x1

    .line 36
    return p0

    .line 37
    :cond_24
    const/4 p0, 0x0

    .line 38
    return p0
.end method
