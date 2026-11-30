.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;
.super Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;
.source "DispatchResponse.java"


# instance fields
.field public final adfOid:Lcom/android/server/uwb/util/ObjectIdentifier;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/util/ObjectIdentifier;)V
    .registers 3

    const/4 v0, 0x0

    .line 110
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;-><init>(I)V

    .line 112
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;->adfOid:Lcom/android/server/uwb/util/ObjectIdentifier;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/util/ObjectIdentifier;Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;-><init>(Lcom/android/server/uwb/util/ObjectIdentifier;)V

    return-void
.end method
