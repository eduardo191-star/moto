.class Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;
.super Ljava/lang/Object;
.source "WifiAwareStateManager.java"


# instance fields
.field public final mAlias:Ljava/lang/String;

.field public final mClientId:I

.field public final mPeerId:I

.field public final mSessionId:I


# direct methods
.method constructor <init>(IIILjava/lang/String;)V
    .registers 5

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 442
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mClientId:I

    .line 443
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mSessionId:I

    .line 444
    iput p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mPeerId:I

    .line 445
    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$PairingInfo;->mAlias:Ljava/lang/String;

    return-void
.end method
