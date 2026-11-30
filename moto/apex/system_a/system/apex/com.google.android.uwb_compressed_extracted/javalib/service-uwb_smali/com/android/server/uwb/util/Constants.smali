.class public abstract Lcom/android/server/uwb/util/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final FIRA_APPLET_AID:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x9

    .line 28
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/uwb/util/Constants;->FIRA_APPLET_AID:[B

    return-void

    :array_a
    .array-data 1
        -0x60t
        0x0t
        0x0t
        0x8t
        0x67t
        0x46t
        0x41t
        0x50t
        0x0t
    .end array-data
.end method
