.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Ljava/util/List;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    sget-object v1, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 10
    .line 11
    sget-object v2, Ljava/time/LocalDate;->EPOCH:Ljava/time/LocalDate;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getLocalDate()Ljava/time/LocalDate;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {v1, v2, p1}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->getUpsertTableRequest(IJ)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method
