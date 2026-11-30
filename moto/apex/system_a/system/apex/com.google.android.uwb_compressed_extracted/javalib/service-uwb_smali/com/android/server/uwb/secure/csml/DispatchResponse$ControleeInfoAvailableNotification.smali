.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;
.super Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;
.source "DispatchResponse.java"


# instance fields
.field public final arbitraryData:[B


# direct methods
.method private constructor <init>([B)V
    .registers 3

    const/4 v0, 0x4

    .line 166
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;-><init>(I)V

    .line 167
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;->arbitraryData:[B

    return-void
.end method

.method synthetic constructor <init>([BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;-><init>([B)V

    return-void
.end method
