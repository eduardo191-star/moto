.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;
.super Ljava/lang/Object;
.source "SessionConfigParams.java"


# instance fields
.field private final mFiraOpenSessionParamsBundle:Landroid/os/PersistableBundle;

.field private final mSessionId:J

.field private final mSessionToken:I


# direct methods
.method public constructor <init>(JILandroid/os/PersistableBundle;)V
    .registers 5

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mSessionId:J

    .line 46
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mSessionToken:I

    .line 47
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mFiraOpenSessionParamsBundle:Landroid/os/PersistableBundle;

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

    .line 67
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 68
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 69
    const-string v1, "session_id"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mSessionId:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 70
    const-string v1, "session_token"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mSessionToken:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 71
    const-string v1, "open_session_params_bundle"

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->mFiraOpenSessionParamsBundle:Landroid/os/PersistableBundle;

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    return-object v0
.end method
