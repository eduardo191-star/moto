.class public final synthetic Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

.field public final synthetic f$1:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;->f$1:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;->f$1:Landroid/net/nsd/NsdServiceInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->$r8$lambda$IW1YLcF8x4Mx0tr2ssJIq_Cc-IM(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method
