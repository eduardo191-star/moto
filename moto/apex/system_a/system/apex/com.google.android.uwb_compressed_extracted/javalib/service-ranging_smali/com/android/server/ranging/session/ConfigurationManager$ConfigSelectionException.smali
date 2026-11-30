.class public Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;
.super Ljava/lang/Exception;
.source "ConfigurationManager.java"


# instance fields
.field private final mReason:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 95
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 96
    iput p2, p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;->mReason:I

    return-void
.end method


# virtual methods
.method public getReason()I
    .registers 1

    .line 100
    iget p0, p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;->mReason:I

    return p0
.end method
