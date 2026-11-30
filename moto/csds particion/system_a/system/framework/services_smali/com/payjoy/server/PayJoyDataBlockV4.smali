.class public Lcom/payjoy/server/PayJoyDataBlockV4;
.super Lcom/payjoy/server/PayJoyDataBlock;
.source "PayJoyDataBlockV4.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "location"    # I

    .line 25
    invoke-direct {p0}, Lcom/payjoy/server/PayJoyDataBlock;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    .line 27
    const/16 v0, 0x45

    iput v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    .line 29
    const/4 v0, 0x4

    iput-byte v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    .line 30
    const/16 v0, 0x3f

    iput v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    .line 31
    iput p2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    .line 32
    return-void
.end method
