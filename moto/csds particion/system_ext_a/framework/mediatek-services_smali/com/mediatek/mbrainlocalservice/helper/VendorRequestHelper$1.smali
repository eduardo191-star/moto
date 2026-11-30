.class Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper$1;
.super Ljava/util/HashMap;
.source "VendorRequestHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 19
    const-string v0, "vo"

    const-string v1, "vendorO"

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    const-string v0, "vv"

    const-string v1, "vendorV"

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    const-string v0, "vx"

    const-string v1, "vendorX"

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    return-void
.end method
