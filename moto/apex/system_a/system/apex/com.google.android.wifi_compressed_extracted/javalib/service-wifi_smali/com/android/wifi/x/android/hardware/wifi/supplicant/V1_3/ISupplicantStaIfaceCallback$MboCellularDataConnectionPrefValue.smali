.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$MboCellularDataConnectionPrefValue;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"


# direct methods
.method public static final toString(B)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 402
    const-string p0, "EXCLUDED"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 405
    const-string p0, "NOT_PREFERRED"

    return-object p0

    :cond_b
    const/4 v0, -0x1

    if-ne p0, v0, :cond_11

    .line 408
    const-string p0, "PREFERRED"

    return-object p0

    .line 410
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
