.class public Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierAutoDetect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NetworkState"
.end annotation


# instance fields
.field private final blacklist mConnected:Z

.field private final blacklist mIsMetered:Z

.field private final blacklist mIsPrivateDnsActive:Z

.field private final blacklist mNetworkIdentifier:Ljava/lang/String;

.field private final blacklist mPrivateDnsServerName:Ljava/lang/String;

.field private final blacklist mSubtype:I

.field private final blacklist mType:I


# direct methods
.method public constructor blacklist <init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V
    .registers 10
    .param p1, "connected"    # Z
    .param p2, "type"    # I
    .param p3, "subtype"    # I
    .param p4, "isMetered"    # Z
    .param p5, "networkIdentifier"    # Ljava/lang/String;
    .param p6, "isPrivateDnsActive"    # Z
    .param p7, "privateDnsServerName"    # Ljava/lang/String;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mConnected:Z

    .line 91
    iput p2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mType:I

    .line 92
    iput p3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mSubtype:I

    .line 93
    iput-boolean p4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mIsMetered:Z

    .line 94
    const-string v0, ""

    if-nez p5, :cond_11

    move-object v1, v0

    goto :goto_12

    :cond_11
    move-object v1, p5

    :goto_12
    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mNetworkIdentifier:Ljava/lang/String;

    .line 95
    iput-boolean p6, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mIsPrivateDnsActive:Z

    .line 96
    if-nez p7, :cond_19

    goto :goto_1a

    :cond_19
    move-object v0, p7

    :goto_1a
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mPrivateDnsServerName:Ljava/lang/String;

    .line 97
    return-void
.end method


# virtual methods
.method public blacklist getConnectionCost()I
    .registers 2

    .line 132
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isMetered()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 133
    const/4 v0, 0x2

    return v0

    .line 135
    :cond_8
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getConnectionSubtype()I
    .registers 3

    .line 140
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isConnected()Z

    move-result v0

    if-nez v0, :cond_8

    .line 141
    const/4 v0, 0x1

    return v0

    .line 144
    :cond_8
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkType()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_44

    .line 189
    :pswitch_10
    return v1

    .line 149
    :pswitch_11
    return v1

    .line 154
    :pswitch_12
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkSubType()I

    move-result v0

    packed-switch v0, :pswitch_data_5c

    .line 186
    return v1

    .line 182
    :pswitch_1a
    const/16 v0, 0x11

    return v0

    .line 180
    :pswitch_1d
    const/16 v0, 0x10

    return v0

    .line 184
    :pswitch_20
    const/16 v0, 0x12

    return v0

    .line 178
    :pswitch_23
    const/16 v0, 0xd

    return v0

    .line 164
    :pswitch_26
    const/4 v0, 0x4

    return v0

    .line 176
    :pswitch_28
    const/16 v0, 0xc

    return v0

    .line 174
    :pswitch_2b
    const/16 v0, 0xf

    return v0

    .line 172
    :pswitch_2e
    const/16 v0, 0xe

    return v0

    .line 162
    :pswitch_31
    const/4 v0, 0x6

    return v0

    .line 170
    :pswitch_33
    const/16 v0, 0xb

    return v0

    .line 168
    :pswitch_36
    const/16 v0, 0xa

    return v0

    .line 160
    :pswitch_39
    const/4 v0, 0x5

    return v0

    .line 166
    :pswitch_3b
    const/16 v0, 0x9

    return v0

    .line 158
    :pswitch_3e
    const/16 v0, 0x8

    return v0

    .line 156
    :pswitch_41
    const/4 v0, 0x7

    return v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_11
    .end packed-switch

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method public blacklist getConnectionType()I
    .registers 3

    .line 123
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isConnected()Z

    move-result v0

    if-nez v0, :cond_8

    .line 124
    const/4 v0, 0x6

    return v0

    .line 126
    :cond_8
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkType()I

    move-result v0

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkSubType()I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$smconvertToConnectionType(II)I

    move-result v0

    return v0
.end method

.method public blacklist getNetworkIdentifier()Ljava/lang/String;
    .registers 2

    .line 117
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mNetworkIdentifier:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getNetworkSubType()I
    .registers 2

    .line 112
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mSubtype:I

    return v0
.end method

.method public blacklist getNetworkType()I
    .registers 2

    .line 104
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mType:I

    return v0
.end method

.method public blacklist getPrivateDnsServerName()Ljava/lang/String;
    .registers 2

    .line 200
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mPrivateDnsServerName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isConnected()Z
    .registers 2

    .line 100
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mConnected:Z

    return v0
.end method

.method public blacklist isMetered()Z
    .registers 2

    .line 108
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mIsMetered:Z

    return v0
.end method

.method public blacklist isPrivateDnsActive()Z
    .registers 2

    .line 195
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->mIsPrivateDnsActive:Z

    return v0
.end method
