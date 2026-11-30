.class Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;
.super Ljava/lang/Object;
.source "UwbServiceCore.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mAttributionSource:Landroid/content/AttributionSource;

.field private final mBinder:Landroid/os/IBinder;

.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceCore;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbServiceCore;Landroid/content/AttributionSource;Landroid/os/IBinder;)V
    .registers 4

    .line 177
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p2, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 179
    iput-object p3, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mBinder:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "binderDied : reset hw enable for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbServiceCore"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mBinder:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, p0}, Lcom/android/server/uwb/UwbServiceCore;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_59

    .line 204
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_59

    .line 205
    :cond_12
    check-cast p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    .line 206
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v2

    iget-object v3, p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v3}, Landroid/content/AttributionSource;->getUid()I

    move-result v3

    if-ne v2, v3, :cond_59

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 207
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 208
    invoke-virtual {v3}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 207
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 209
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 210
    invoke-virtual {v3}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 209
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 211
    invoke-virtual {p0}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object p0

    iget-object p1, p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_59

    return v0

    :cond_59
    :goto_59
    return v1
.end method

.method public getAttributionSource()Landroid/content/AttributionSource;
    .registers 1

    .line 183
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 216
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    .line 217
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {p0}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 216
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public linkToDeath()V
    .registers 3

    .line 188
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    .line 190
    :catch_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to register for death recipient for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UwbServiceCore"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 222
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlinkToDeath()V
    .registers 3

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_6
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_6} :catch_6

    :catch_6
    return-void
.end method
