.class public final Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# direct methods
.method public static onboardingStateToNotificationId(I)I
    .registers 3

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eqz p0, :cond_16

    .line 3
    .line 4
    const/4 v1, 0x2

    .line 5
    if-eq p0, v0, :cond_15

    .line 6
    .line 7
    if-eq p0, v1, :cond_f

    .line 8
    .line 9
    const-string v0, "Invalid state "

    .line 10
    .line 11
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 12
    .line 13
    .line 14
    :goto_d
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_f
    const-string p0, "We don\'t send notification for hide state"

    .line 17
    .line 18
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    goto :goto_d

    .line 22
    :cond_15
    return v1

    .line 23
    :cond_16
    return v0
.end method
