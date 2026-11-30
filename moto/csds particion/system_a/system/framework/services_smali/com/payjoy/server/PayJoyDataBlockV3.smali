.class public Lcom/payjoy/server/PayJoyDataBlockV3;
.super Lcom/payjoy/server/PayJoyDataBlock;
.source "PayJoyDataBlockV3.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "location"    # I

    .line 26
    invoke-direct {p0}, Lcom/payjoy/server/PayJoyDataBlock;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    .line 31
    nop

    .line 32
    const/16 v0, 0x3d8

    iput v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    .line 36
    const/4 v0, 0x3

    iput-byte v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    .line 37
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    add-int/lit8 v0, v0, -0x6

    iput v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    .line 38
    iput p2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    .line 39
    return-void
.end method
