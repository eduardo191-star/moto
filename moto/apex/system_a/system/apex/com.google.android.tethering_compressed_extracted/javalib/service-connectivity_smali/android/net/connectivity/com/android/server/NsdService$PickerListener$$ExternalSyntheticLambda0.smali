.class public final synthetic Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$$ExternalSyntheticLambda0;->f$2:Z

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->$r8$lambda$JaMRveXp8GYlREvUelozjUV6v8M(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    return-void
.end method
