.class Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;
.super Ljava/lang/Object;
.source "UwbSessionManager.java"


# instance fields
.field public final mAddressListOverride:Ljava/util/List;

.field public final mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

.field public final mReason:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public final mUwbSession:Lcom/android/server/uwb/UwbSessionManager$UwbSession;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)V
    .registers 5

    .line 2302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2303
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mUwbSession:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2304
    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 2305
    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mAddressListOverride:Ljava/util/List;

    .line 2306
    iput-object p4, p0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mReason:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    return-void
.end method
