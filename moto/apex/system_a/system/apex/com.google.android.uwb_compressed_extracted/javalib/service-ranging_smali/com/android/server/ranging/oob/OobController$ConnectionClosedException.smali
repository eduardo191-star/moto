.class public Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;
.super Ljava/lang/Exception;
.source "OobController.java"


# instance fields
.field private final mReason:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 71
    const-string v0, "OOB connection closed"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 72
    iput p1, p0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;->mReason:I

    return-void
.end method


# virtual methods
.method public getReason()I
    .registers 1

    .line 76
    iget p0, p0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;->mReason:I

    return p0
.end method
