.class public final synthetic Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;->f$1:I

    check-cast p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->$r8$lambda$1MmOPFJjtMBww37vztJuBGpfMjc(Ljava/lang/String;ILcom/android/server/wifi/WifiNetworkFactory$AccessPoint;)Z

    move-result p0

    return p0
.end method
