.class public abstract Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
.super Ljava/lang/Object;
.source "OobMessage.java"


# instance fields
.field protected id:Lcom/android/server/ranging/oob/packets/MessageId;

.field protected version:Lcom/android/server/ranging/oob/packets/Version;


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract build()Lcom/android/server/ranging/oob/packets/OobMessage;
.end method

.method protected abstract self()Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
.end method
