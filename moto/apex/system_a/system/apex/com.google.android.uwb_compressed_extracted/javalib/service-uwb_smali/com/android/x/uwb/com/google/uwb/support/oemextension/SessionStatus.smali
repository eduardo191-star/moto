.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;
.super Ljava/lang/Object;
.source "SessionStatus.java"


# instance fields
.field private final mAppPackageName:Ljava/lang/String;

.field private final mProtocolName:Ljava/lang/String;

.field private final mReasonCode:I

.field private final mSessionId:J

.field private final mSessionToken:I

.field private final mState:I


# direct methods
.method private constructor <init>(JIILjava/lang/String;ILjava/lang/String;)V
    .registers 8

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mSessionId:J

    .line 80
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mState:I

    .line 81
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mReasonCode:I

    .line 82
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mAppPackageName:Ljava/lang/String;

    .line 83
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mSessionToken:I

    .line 84
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mProtocolName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(JIILjava/lang/String;ILjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$1;)V
    .registers 9

    .line 30
    invoke-direct/range {p0 .. p7}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;-><init>(JIILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 88
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 89
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 90
    const-string v1, "session_id"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mSessionId:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 91
    const-string v1, "state"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mState:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 92
    const-string v1, "reason_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mReasonCode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 93
    const-string v1, "app_package_name"

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mAppPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v1, "session_token"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mSessionToken:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 95
    const-string v1, "protocol_name"

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->mProtocolName:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
