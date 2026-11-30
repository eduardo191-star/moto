.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/datatypes/MedicalDataSource;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalDataSource;->getPackageName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 12
    .line 13
    .line 14
    move-result-wide p0

    .line 15
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
