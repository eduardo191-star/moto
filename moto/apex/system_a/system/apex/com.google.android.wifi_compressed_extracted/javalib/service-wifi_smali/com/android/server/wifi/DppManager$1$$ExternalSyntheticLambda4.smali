.class public final synthetic Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/DppManager$1;

.field public final synthetic f$1:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/DppManager$1;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/DppManager$1;

    iput-object p2, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/WifiConfiguration;

    iput-boolean p3, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/DppManager$1;

    iget-object v1, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/WifiConfiguration;

    iget-boolean p0, p0, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/DppManager$1;->$r8$lambda$T_odvaeQzPMXbxYd5RLmi_9nNSk(Lcom/android/server/wifi/DppManager$1;Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method
