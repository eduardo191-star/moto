.class public final synthetic Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, Ljava/time/Instant;

    .line 2
    .line 3
    sget-object p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->GRANT_TIME_TO_START_ACCESS_DATE_PERIOD:Ljava/time/Period;

    .line 4
    .line 5
    invoke-virtual {p1, p0}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
