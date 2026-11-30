.class public Landroid/net/connectivity/com/android/net/module/util/LegacyStruct;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "LegacyStruct.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    return-void
.end method


# virtual methods
.method public final blacklist writeToBytes(Ljava/nio/ByteOrder;)[B
    .registers 3
    .param p1, "order"    # Ljava/nio/ByteOrder;

    .line 31
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/LegacyStruct;->legacyWriteToBytes(Ljava/nio/ByteOrder;)[B

    move-result-object v0

    return-object v0
.end method
