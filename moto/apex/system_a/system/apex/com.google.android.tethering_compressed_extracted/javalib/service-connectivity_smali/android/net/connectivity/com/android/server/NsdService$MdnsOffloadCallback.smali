.class Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MdnsOffloadCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 2

    .line 2940
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void
.end method


# virtual methods
.method public onOffloadStartOrUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V
    .registers 4

    .line 2944
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$msendOffloadServiceInfosUpdate(Landroid/net/connectivity/com/android/server/NsdService;Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;Z)V

    return-void
.end method

.method public onOffloadStop(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V
    .registers 4

    .line 2950
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$msendOffloadServiceInfosUpdate(Landroid/net/connectivity/com/android/server/NsdService;Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;Z)V

    return-void
.end method
