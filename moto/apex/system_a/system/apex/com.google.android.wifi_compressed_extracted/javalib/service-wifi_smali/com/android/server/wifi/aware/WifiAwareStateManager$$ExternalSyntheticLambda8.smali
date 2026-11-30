.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field public final synthetic f$1:Landroid/net/wifi/IBooleanListener;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$1:Landroid/net/wifi/IBooleanListener;

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$1:Landroid/net/wifi/IBooleanListener;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->$r8$lambda$rGoVzjIvRcfcnLr5awHzCHCoWWE(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IBooleanListener;Ljava/lang/String;)V

    return-void
.end method
