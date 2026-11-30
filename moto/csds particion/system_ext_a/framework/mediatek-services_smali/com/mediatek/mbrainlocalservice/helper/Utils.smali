.class public Lcom/mediatek/mbrainlocalservice/helper/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final FIRST_API_LEVEL:I

.field private static final PROP_FIRST_API_LEVEL:Ljava/lang/String; = "ro.board.first_api_level"

.field private static final REQUIRED_VENDOR_API_LEVEL:I = 0x22

.field private static final VENDOR_API_LEVEL:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 16
    const-string v0, "ro.vendor.api_level"

    sget v1, Landroid/os/Build$VERSION;->DEVICE_INITIAL_SDK_INT:I

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/mbrainlocalservice/helper/Utils;->VENDOR_API_LEVEL:I

    .line 19
    const-string v0, "ro.board.first_api_level"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/mbrainlocalservice/helper/Utils;->FIRST_API_LEVEL:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertByteToMByte(J)J
    .registers 6
    .param p0, "bytes"    # J

    .line 26
    const-wide/16 v0, 0x400

    div-long v2, p0, v0

    div-long/2addr v2, v0

    return-wide v2
.end method

.method public static isAirplaneModeOn(Landroid/content/Context;)Z
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 57
    const/4 v0, 0x0

    if-eqz p0, :cond_12

    .line 58
    nop

    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_11

    const/4 v0, 0x1

    .line 58
    :cond_11
    return v0

    .line 61
    :cond_12
    return v0
.end method

.method public static isValidString(Ljava/lang/String;)Z
    .registers 2
    .param p0, "str"    # Ljava/lang/String;

    .line 22
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public static isVendorFreezeConditionPass()Z
    .registers 2

    .line 46
    sget v0, Lcom/mediatek/mbrainlocalservice/helper/Utils;->FIRST_API_LEVEL:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_8

    .line 47
    const/4 v0, 0x0

    return v0

    .line 49
    :cond_8
    const/4 v0, 0x1

    return v0
.end method

.method public static isVendorOverV()Z
    .registers 2

    .line 53
    sget v0, Lcom/mediatek/mbrainlocalservice/helper/Utils;->VENDOR_API_LEVEL:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static varargs mergeJSONObject([Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 8
    .param p0, "jsonObjects"    # [Lorg/json/JSONObject;

    .line 30
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 32
    .local v0, "mergedObject":Lorg/json/JSONObject;
    :try_start_5
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_27

    aget-object v3, p0, v2

    .line 33
    .local v3, "obj":Lorg/json/JSONObject;
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 34
    .local v4, "it":Ljava/util/Iterator;
    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_24

    .line 35
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 36
    .local v5, "key":Ljava/lang/String;
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_22
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_22} :catch_28

    .line 37
    nop

    .end local v5    # "key":Ljava/lang/String;
    goto :goto_f

    .line 32
    .end local v3    # "obj":Lorg/json/JSONObject;
    .end local v4    # "it":Ljava/util/Iterator;
    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 39
    :cond_27
    return-object v0

    .line 40
    :catch_28
    move-exception v1

    .line 41
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method
