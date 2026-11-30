.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;
.super Ljava/lang/Object;
.source "SessionConfigParams.java"


# instance fields
.field private mOpenSessionParamsBundle:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionToken:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 99
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionToken:I

    .line 100
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mOpenSessionParamsBundle:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;
    .registers 5

    .line 118
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget v3, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionToken:I

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mOpenSessionParamsBundle:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 119
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PersistableBundle;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;-><init>(JILandroid/os/PersistableBundle;)V

    return-object v0
.end method

.method public setOpenSessionParamsBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mOpenSessionParamsBundle:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessiontoken(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;
    .registers 2

    .line 108
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->mSessionToken:I

    return-object p0
.end method
