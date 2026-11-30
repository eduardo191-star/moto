.class public Lcom/android/server/wifi/util/InformationElementUtil$Interworking;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public ant:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public hessid:J

.field public internet:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1570
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1571
    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->ant:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const/4 v0, 0x0

    .line 1572
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->internet:Z

    const-wide/16 v0, 0x0

    .line 1573
    iput-wide v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->hessid:J

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 8

    .line 1576
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0x6b

    if-ne v0, v1, :cond_72

    .line 1579
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1580
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 1581
    invoke-static {}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object v2

    and-int/lit8 v3, v1, 0xf

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->ant:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    and-int/lit8 v1, v1, 0x10

    const/4 v2, 0x1

    if-eqz v1, :cond_27

    move v1, v2

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    .line 1582
    :goto_28
    iput-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->internet:Z

    .line 1588
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/4 v3, 0x7

    const/4 v4, 0x3

    const/16 v5, 0x9

    if-eq v1, v2, :cond_4c

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-eq v1, v4, :cond_4c

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-eq v1, v3, :cond_4c

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-ne v1, v5, :cond_43

    goto :goto_4c

    .line 1592
    :cond_43
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    const-string p1, "Bad Interworking element length: "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    .line 1596
    :cond_4c
    :goto_4c
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-eq v1, v4, :cond_56

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-ne v1, v5, :cond_5c

    .line 1597
    :cond_56
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    .line 1600
    :cond_5c
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    if-eq v1, v3, :cond_68

    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p1, p1

    if-ne p1, v5, :cond_67

    goto :goto_68

    :cond_67
    return-void

    .line 1601
    :cond_68
    :goto_68
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x6

    invoke-static {v0, p1, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->hessid:J

    return-void

    .line 1577
    :cond_72
    const-string p0, "Element id is not INTERWORKING, : "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method
