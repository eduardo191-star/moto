.class Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"


# instance fields
.field public final policyIds:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 183
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;->policyIds:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public matchesResults(Ljava/util/List;)Z
    .registers 4

    .line 187
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 188
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    .line 189
    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    int-to-byte v1, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 191
    :cond_20
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 192
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;->policyIds:Ljava/util/List;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{policyIds: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;->policyIds:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
