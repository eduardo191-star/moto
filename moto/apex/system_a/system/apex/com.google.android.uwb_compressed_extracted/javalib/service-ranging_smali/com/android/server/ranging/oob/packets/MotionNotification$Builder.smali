.class public final Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$MotionNotificationBuilder;
.source "MotionNotification.java"


# instance fields
.field protected motion:Lcom/android/server/ranging/oob/packets/Motion;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$MotionNotificationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/MotionNotification;
    .registers 3

    .line 90
    new-instance v0, Lcom/android/server/ranging/oob/packets/MotionNotification;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/MotionNotification;-><init>(Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;Lcom/android/server/ranging/oob/packets/MotionNotification-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 78
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;->build()Lcom/android/server/ranging/oob/packets/MotionNotification;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setMotion(Lcom/android/server/ranging/oob/packets/Motion;)Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    .line 95
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;->self()Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;

    move-result-object p0

    return-object p0
.end method
