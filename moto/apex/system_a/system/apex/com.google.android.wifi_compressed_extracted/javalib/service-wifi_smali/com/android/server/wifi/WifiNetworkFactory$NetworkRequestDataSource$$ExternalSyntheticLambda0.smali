.class public final synthetic Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/Set;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;->$r8$lambda$QD18oUVei_A_BYSpnmUkUPFurIg(Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;Ljava/lang/String;Ljava/util/Set;)V

    return-void
.end method
