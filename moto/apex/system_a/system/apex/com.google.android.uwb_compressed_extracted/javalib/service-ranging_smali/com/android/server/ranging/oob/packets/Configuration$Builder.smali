.class public abstract Lcom/android/server/ranging/oob/packets/Configuration$Builder;
.super Ljava/lang/Object;
.source "Configuration.java"


# instance fields
.field protected technology:Lcom/android/server/ranging/oob/packets/Technology;


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract build()Lcom/android/server/ranging/oob/packets/Configuration;
.end method

.method protected abstract self()Lcom/android/server/ranging/oob/packets/Configuration$Builder;
.end method
