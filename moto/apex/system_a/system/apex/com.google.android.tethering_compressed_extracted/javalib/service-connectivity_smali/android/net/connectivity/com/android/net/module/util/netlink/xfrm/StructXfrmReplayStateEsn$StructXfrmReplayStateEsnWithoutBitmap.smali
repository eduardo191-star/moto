.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmReplayStateEsn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StructXfrmReplayStateEsnWithoutBitmap"
.end annotation


# static fields
.field public static final STRUCT_SIZE:I = 0x18


# instance fields
.field public final bmpLen:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field private final mBmpLenInBytes:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Computed;
    .end annotation
.end field

.field public final oSeq:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final oSeqHi:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final replayWindow:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final seq:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final seqHi:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmBmpLenInBytes(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->mBmpLenInBytes:I

    return p0
.end method

.method public constructor <init>(JJJJJJ)V
    .registers 13

    .line 180
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 181
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->bmpLen:J

    .line 182
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->oSeq:J

    .line 183
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->seq:J

    .line 184
    iput-wide p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->oSeqHi:J

    .line 185
    iput-wide p9, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->seqHi:J

    .line 186
    iput-wide p11, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->replayWindow:J

    const-wide/16 p3, 0x80

    cmp-long p3, p1, p3

    if-gtz p3, :cond_3e

    const-wide/16 p3, 0x20

    mul-long/2addr p3, p1

    cmp-long p3, p3, p11

    if-nez p3, :cond_22

    long-to-int p1, p1

    mul-int/lit8 p1, p1, 0x4

    .line 200
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->mBmpLenInBytes:I

    return-void

    .line 193
    :cond_22
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "bmpLen not aligned with replayWindow. bmpLen: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " replayWindow "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p11, p12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 189
    :cond_3e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Invalid bmpLen "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
