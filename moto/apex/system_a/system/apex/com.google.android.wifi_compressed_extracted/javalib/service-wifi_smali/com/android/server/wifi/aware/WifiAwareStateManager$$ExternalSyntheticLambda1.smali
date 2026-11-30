.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/wifi/IIntegerListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;ILandroid/net/wifi/IIntegerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/IIntegerListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/IIntegerListener;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->$r8$lambda$3pRqJX-AguEKv93pMHE86fN1hv0(Lcom/android/server/wifi/aware/WifiAwareStateManager;ILandroid/net/wifi/IIntegerListener;)V

    return-void
.end method
