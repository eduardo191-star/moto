.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureSessionAbortedNotification;
.super Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;
.source "DispatchResponse.java"


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x3

    .line 134
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureSessionAbortedNotification;-><init>()V

    return-void
.end method
