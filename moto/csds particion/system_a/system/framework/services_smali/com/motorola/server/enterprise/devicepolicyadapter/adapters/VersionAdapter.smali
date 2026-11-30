.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;
.super Ljava/lang/Object;
.source "VersionAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMajorVersion()J
    .registers 3

    .line 13
    const-wide/16 v0, 0xf

    return-wide v0
.end method

.method public getMinorVersion()J
    .registers 3

    .line 17
    const-wide/16 v0, 0x2

    return-wide v0
.end method

.method public getPatchVersion()J
    .registers 3

    .line 21
    const-wide/16 v0, 0x0

    return-wide v0
.end method
