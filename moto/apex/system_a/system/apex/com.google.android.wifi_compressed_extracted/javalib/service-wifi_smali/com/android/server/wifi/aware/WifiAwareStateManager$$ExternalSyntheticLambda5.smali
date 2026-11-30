.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field public final synthetic f$1:Landroid/net/wifi/IListListener;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IListListener;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$1:Landroid/net/wifi/IListListener;

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$1:Landroid/net/wifi/IListListener;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->$r8$lambda$AZWZWZZy0jSf-qb06KTiqw9sdPo(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/net/wifi/IListListener;Ljava/lang/String;)V

    return-void
.end method
