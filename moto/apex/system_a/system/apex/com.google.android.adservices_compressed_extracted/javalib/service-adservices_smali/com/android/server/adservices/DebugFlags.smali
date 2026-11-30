.class public final Lcom/android/server/adservices/DebugFlags;
.super Lcom/android/adservices/service/CommonDebugFlags;
.source "DebugFlags.java"


# static fields
.field private static final sInstance:Lcom/android/server/adservices/DebugFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Lcom/android/server/adservices/DebugFlags;

    invoke-direct {v0}, Lcom/android/server/adservices/DebugFlags;-><init>()V

    sput-object v0, Lcom/android/server/adservices/DebugFlags;->sInstance:Lcom/android/server/adservices/DebugFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/android/adservices/service/CommonDebugFlags;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/server/adservices/DebugFlags;
    .registers 1

    .line 34
    sget-object v0, Lcom/android/server/adservices/DebugFlags;->sInstance:Lcom/android/server/adservices/DebugFlags;

    return-object v0
.end method
