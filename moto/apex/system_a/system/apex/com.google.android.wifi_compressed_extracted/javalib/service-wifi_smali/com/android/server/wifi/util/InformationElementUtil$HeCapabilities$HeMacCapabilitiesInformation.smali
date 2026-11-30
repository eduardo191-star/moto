.class Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# static fields
.field public static endOffset:I = 0x5

.field public static startOffset:I


# instance fields
.field public isBroadcastTwtSupported:Z

.field public isTwtRequesterSupported:Z

.field public isTwtResponderSupported:Z

.field private mBitSet:Ljava/util/BitSet;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1108
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isTwtRequesterSupported:Z

    .line 1109
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isTwtResponderSupported:Z

    .line 1110
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isBroadcastTwtSupported:Z

    .line 1111
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/util/InformationElementUtil-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;-><init>()V

    return-void
.end method


# virtual methods
.method public from([B)V
    .registers 3

    .line 1115
    invoke-static {p1}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    const/4 v0, 0x1

    .line 1116
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isTwtRequesterSupported:Z

    .line 1117
    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isTwtResponderSupported:Z

    .line 1118
    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    const/16 v0, 0x14

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isBroadcastTwtSupported:Z

    return-void
.end method
