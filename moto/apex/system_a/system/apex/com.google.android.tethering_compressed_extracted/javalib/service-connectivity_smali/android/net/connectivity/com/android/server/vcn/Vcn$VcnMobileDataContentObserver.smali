.class Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;
.super Landroid/database/ContentObserver;
.source "Vcn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/Vcn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnMobileDataContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/os/Handler;)V
    .registers 3

    .line 730
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    .line 731
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/Vcn-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 736
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
