.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;
.super Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;
.source "DispatchResponse.java"


# instance fields
.field public final defaultSessionId:Ljava/util/Optional;


# direct methods
.method private constructor <init>(Ljava/util/Optional;)V
    .registers 3

    const/4 v0, 0x1

    .line 123
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;-><init>(I)V

    .line 125
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;->defaultSessionId:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;-><init>(Ljava/util/Optional;)V

    return-void
.end method
