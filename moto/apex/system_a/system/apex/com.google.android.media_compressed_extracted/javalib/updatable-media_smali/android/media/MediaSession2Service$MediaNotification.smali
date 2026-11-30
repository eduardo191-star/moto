.class public Landroid/media/MediaSession2Service$MediaNotification;
.super Ljava/lang/Object;
.source "MediaSession2Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/MediaSession2Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaNotification"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final blacklist mNotification:Landroid/app/Notification;

.field private final blacklist mNotificationId:I


# direct methods
.method public constructor whitelist <init>(ILandroid/app/Notification;)V
    .registers 3

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_a

    .line 328
    iput p1, p0, Landroid/media/MediaSession2Service$MediaNotification;->mNotificationId:I

    .line 329
    iput-object p2, p0, Landroid/media/MediaSession2Service$MediaNotification;->mNotification:Landroid/app/Notification;

    return-void

    .line 326
    :cond_a
    const-string p0, "notification shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public whitelist getNotification()Landroid/app/Notification;
    .registers 1

    .line 348
    iget-object p0, p0, Landroid/media/MediaSession2Service$MediaNotification;->mNotification:Landroid/app/Notification;

    return-object p0
.end method

.method public whitelist getNotificationId()I
    .registers 1

    .line 338
    iget p0, p0, Landroid/media/MediaSession2Service$MediaNotification;->mNotificationId:I

    return p0
.end method
