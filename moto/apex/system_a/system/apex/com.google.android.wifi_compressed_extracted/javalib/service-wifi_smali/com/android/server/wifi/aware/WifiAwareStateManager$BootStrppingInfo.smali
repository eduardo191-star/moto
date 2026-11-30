.class Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;
.super Ljava/lang/Object;
.source "WifiAwareStateManager.java"


# instance fields
.field public final mClientId:I

.field public final mIsComeBackFollowUp:Z

.field public final mMethod:I

.field public final mPeerId:I

.field public final mSessionId:I

.field public final mSsi:[B


# direct methods
.method constructor <init>(IIIIZ[B)V
    .registers 7

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mClientId:I

    .line 460
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSessionId:I

    .line 461
    iput p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mPeerId:I

    .line 462
    iput p4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mMethod:I

    .line 463
    iput-boolean p5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mIsComeBackFollowUp:Z

    .line 464
    iput-object p6, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$BootStrppingInfo;->mSsi:[B

    return-void
.end method
