.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/util/ArrayMap;


# direct methods
.method public synthetic constructor <init>(Landroid/util/ArrayMap;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda2;->f$0:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda2;->f$0:Landroid/util/ArrayMap;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;

    invoke-static {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->$r8$lambda$QuDuqX7DDQofpLdx2LCptdfbky0(Landroid/util/ArrayMap;Ljava/lang/Integer;Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;)V

    return-void
.end method
