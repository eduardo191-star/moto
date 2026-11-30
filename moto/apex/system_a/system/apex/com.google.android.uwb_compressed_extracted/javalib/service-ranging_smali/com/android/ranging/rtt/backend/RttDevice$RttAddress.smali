.class public Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;
.super Ljava/lang/Object;
.source "RttDevice.java"


# instance fields
.field mAddress:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;->mAddress:[B

    return-void
.end method


# virtual methods
.method public toBytes()[B
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttDevice$RttAddress;->mAddress:[B

    return-object p0
.end method
