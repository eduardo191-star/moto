.class public final synthetic Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;

.field public final synthetic f$1:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;

    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiConfiguration;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->$r8$lambda$5UQ4LNGyTxkj6KEcUkK5DtC8GYE(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
