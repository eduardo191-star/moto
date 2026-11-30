.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;

    check-cast p1, Landroid/content/Intent;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;->$r8$lambda$bBteYV7AV5s3P5rYA6gxmmO_Uxg(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;Landroid/content/Intent;)V

    return-void
.end method
