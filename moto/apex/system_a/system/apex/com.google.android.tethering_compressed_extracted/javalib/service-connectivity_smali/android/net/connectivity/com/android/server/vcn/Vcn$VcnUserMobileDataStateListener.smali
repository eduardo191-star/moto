.class Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "Vcn.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$UserMobileDataStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/Vcn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VcnUserMobileDataStateListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;)V
    .registers 2

    .line 741
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onUserMobileDataStateChanged(Z)V
    .registers 2

    .line 746
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
