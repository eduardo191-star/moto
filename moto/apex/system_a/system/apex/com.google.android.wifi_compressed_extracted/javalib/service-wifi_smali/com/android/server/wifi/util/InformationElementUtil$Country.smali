.class public Lcom/android/server/wifi/util/InformationElementUtil$Country;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public mCountryCode:Ljava/lang/String;

.field private mValid:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 2877
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2878
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mValid:Z

    .line 2879
    const-string v0, "00"

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mCountryCode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 6

    const/4 v0, 0x0

    .line 2893
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mValid:Z

    if-eqz p1, :cond_69

    .line 2894
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    if-eqz v1, :cond_69

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_10

    goto :goto_69

    .line 2895
    :cond_10
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 2897
    :try_start_1c
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    .line 2898
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    .line 2899
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-char p1, p1

    const/16 v3, 0x20

    if-eq p1, v3, :cond_3d

    const/16 v3, 0x4f

    if-eq p1, v3, :cond_3d

    const/16 v3, 0x49

    if-ne p1, v3, :cond_4a

    .line 2903
    :cond_3d
    invoke-static {v1}, Ljava/lang/Character;->isLetterOrDigit(I)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 2904
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(I)Z

    move-result p1

    if-eqz p1, :cond_4a

    const/4 v0, 0x1

    :cond_4a
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mValid:Z

    if-eqz v0, :cond_69

    .line 2906
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mCountryCode:Ljava/lang/String;
    :try_end_69
    .catch Ljava/nio/BufferUnderflowException; {:try_start_1c .. :try_end_69} :catch_69

    :catch_69
    :cond_69
    :goto_69
    return-void
.end method

.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 2924
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public isValid()Z
    .registers 1

    .line 2917
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Country;->mValid:Z

    return p0
.end method
