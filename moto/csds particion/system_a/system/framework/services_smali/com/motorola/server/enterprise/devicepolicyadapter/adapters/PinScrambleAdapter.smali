.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;
.super Ljava/lang/Object;
.source "PinScrambleAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSystemPropertyName()Ljava/lang/String;
    .registers 2

    .line 12
    const-string v0, "scramble_pin_layout"

    return-object v0
.end method
