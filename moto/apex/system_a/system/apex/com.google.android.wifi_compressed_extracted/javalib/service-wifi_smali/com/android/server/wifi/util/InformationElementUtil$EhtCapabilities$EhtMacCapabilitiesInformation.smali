.class public Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# static fields
.field public static endOffset:I = 0x1

.field public static startOffset:I


# instance fields
.field public isEpcsPriorityAccessSupported:Z

.field public isRestrictedTwtSupported:Z

.field private mBitSet:Ljava/util/BitSet;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1190
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isEpcsPriorityAccessSupported:Z

    .line 1191
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isRestrictedTwtSupported:Z

    .line 1192
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    return-void
.end method


# virtual methods
.method public from([B)V
    .registers 3

    .line 1196
    invoke-static {p1}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    const/4 v0, 0x0

    .line 1197
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isEpcsPriorityAccessSupported:Z

    .line 1198
    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->mBitSet:Ljava/util/BitSet;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isRestrictedTwtSupported:Z

    return-void
.end method
