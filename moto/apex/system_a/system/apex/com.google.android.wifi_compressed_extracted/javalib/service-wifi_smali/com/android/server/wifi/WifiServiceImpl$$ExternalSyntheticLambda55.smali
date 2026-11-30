.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Landroid/net/wifi/IMacAddressListListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Ljava/util/Set;Landroid/net/wifi/IMacAddressListListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$2:Landroid/net/wifi/IMacAddressListListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$1:Ljava/util/Set;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda55;->f$2:Landroid/net/wifi/IMacAddressListListener;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$D4MDAL2M62xuj_xEvpWA-oJCR8E(Lcom/android/server/wifi/WifiServiceImpl;Ljava/util/Set;Landroid/net/wifi/IMacAddressListListener;)V

    return-void
.end method
