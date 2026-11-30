.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->$r8$lambda$GEz7TB6AJNwa3E7Geuo9XNUn4s0(Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
