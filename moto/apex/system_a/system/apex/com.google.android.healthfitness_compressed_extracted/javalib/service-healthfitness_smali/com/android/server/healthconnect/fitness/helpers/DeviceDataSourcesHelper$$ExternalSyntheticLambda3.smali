.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public synthetic f$0:Ljava/lang/String;

.field public synthetic f$1:J


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    .line 2
    .line 3
    iget-wide v1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;->f$1:J

    .line 4
    .line 5
    check-cast p1, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 6
    .line 7
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_1a

    .line 16
    .line 17
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetappInfoId(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)J

    .line 18
    .line 19
    .line 20
    move-result-wide p0

    .line 21
    cmp-long p0, p0, v1

    .line 22
    .line 23
    if-nez p0, :cond_1a

    .line 24
    .line 25
    const/4 p0, 0x1

    .line 26
    return p0

    .line 27
    :cond_1a
    const/4 p0, 0x0

    .line 28
    return p0
.end method
