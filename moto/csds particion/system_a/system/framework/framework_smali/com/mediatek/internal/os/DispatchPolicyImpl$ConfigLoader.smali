.class Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;
.super Ljava/lang/Object;
.source "DispatchPolicyImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/os/DispatchPolicyImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ConfigLoader"
.end annotation


# instance fields
.field private blacklist mReader:Landroid/util/JsonReader;


# direct methods
.method public constructor blacklist <init>(Ljava/io/InputStreamReader;)V
    .registers 4
    .param p1, "in"    # Ljava/io/InputStreamReader;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/util/JsonReader;

    invoke-direct {v0, p1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/JsonReader;->setLenient(Z)V

    .line 72
    return-void
.end method

.method private blacklist readPackageList(Ljava/util/HashSet;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    .local p1, "results":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->beginArray()V

    .line 97
    :goto_5
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 98
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 100
    .end local v0    # "name":Ljava/lang/String;
    goto :goto_5

    .line 101
    :cond_17
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->endArray()V

    .line 102
    return-void
.end method


# virtual methods
.method public blacklist load(Ljava/util/HashSet;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 79
    .local p1, "results":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->beginObject()V

    .line 80
    :goto_5
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 81
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v0

    .line 82
    .local v0, "name":Ljava/lang/String;
    invoke-static {}, Lcom/mediatek/internal/os/DispatchPolicyImpl;->-$$Nest$sfgetAPP32_BOOST_CONFIG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 83
    invoke-direct {p0, p1}, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->readPackageList(Ljava/util/HashSet;)V

    goto :goto_26

    .line 85
    :cond_21
    iget-object v1, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    .line 87
    .end local v0    # "name":Ljava/lang/String;
    :goto_26
    goto :goto_5

    .line 88
    :cond_27
    iget-object v0, p0, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->endObject()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2c} :catch_2d

    .line 92
    goto :goto_38

    .line 89
    :catch_2d
    move-exception v0

    .line 90
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 91
    const-string v1, "app32_boost"

    const-string v2, "invalid config"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .end local v0    # "e":Ljava/io/IOException;
    :goto_38
    return-void
.end method
