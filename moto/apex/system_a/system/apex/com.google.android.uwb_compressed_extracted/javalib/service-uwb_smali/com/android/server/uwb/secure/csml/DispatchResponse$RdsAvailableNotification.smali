.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;
.super Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;
.source "DispatchResponse.java"


# instance fields
.field public final arbitraryData:Ljava/util/Optional;

.field public final sessionId:I


# direct methods
.method private constructor <init>(I[B)V
    .registers 4

    const/4 v0, 0x2

    .line 149
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/DispatchResponse$Notification;-><init>(I)V

    .line 150
    iput p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->sessionId:I

    if-nez p2, :cond_f

    .line 152
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->arbitraryData:Ljava/util/Optional;

    return-void

    .line 154
    :cond_f
    invoke-static {p2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;->arbitraryData:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(I[BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;-><init>(I[B)V

    return-void
.end method
