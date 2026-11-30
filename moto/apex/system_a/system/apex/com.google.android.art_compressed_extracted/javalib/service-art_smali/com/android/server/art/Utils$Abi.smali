.class public abstract Lcom/android/server/art/Utils$Abi;
.super Ljava/lang/Object;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Utils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Abi"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 598
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/Utils$Abi;
    .registers 4

    .line 601
    new-instance v0, Lcom/android/server/art/AutoValue_Utils_Abi;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/AutoValue_Utils_Abi;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method abstract isPrimaryAbi()Z
.end method

.method abstract isa()Ljava/lang/String;
.end method

.method abstract name()Ljava/lang/String;
.end method
