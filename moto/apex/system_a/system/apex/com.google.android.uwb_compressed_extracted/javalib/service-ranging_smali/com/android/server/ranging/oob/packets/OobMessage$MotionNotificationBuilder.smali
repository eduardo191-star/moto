.class public abstract Lcom/android/server/ranging/oob/packets/OobMessage$MotionNotificationBuilder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
.source "OobMessage.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 223
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;-><init>()V

    .line 224
    sget-object v0, Lcom/android/server/ranging/oob/packets/MessageId;->MotionNotification:Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    return-void
.end method
