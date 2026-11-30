.class public final synthetic Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->$r8$lambda$nTPdfVOiYpiJaKhZ92c5hDpx-Sk(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    return-void
.end method
