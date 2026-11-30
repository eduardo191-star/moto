.class public final Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;
.super Ljava/lang/Object;
.source "RangingServiceManager.java"


# instance fields
.field public final mParams:Landroid/ranging/raw/RawResponderRangingConfig;

.field public final mRangingDevice:Landroid/ranging/RangingDevice;

.field public final mSession:Lcom/android/server/ranging/session/RangingSession;


# direct methods
.method public constructor <init>(Landroid/ranging/raw/RawResponderRangingConfig;Lcom/android/server/ranging/session/RangingSession;Landroid/ranging/RangingDevice;)V
    .registers 4

    .line 518
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 519
    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mParams:Landroid/ranging/raw/RawResponderRangingConfig;

    .line 520
    iput-object p2, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mSession:Lcom/android/server/ranging/session/RangingSession;

    .line 521
    iput-object p3, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-void
.end method
