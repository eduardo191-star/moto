.class Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService$PickerListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingCallback"
.end annotation


# instance fields
.field final mEventCode:I

.field final mServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 3

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 430
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;->mServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 431
    iput p2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$PendingCallback;->mEventCode:I

    return-void
.end method
