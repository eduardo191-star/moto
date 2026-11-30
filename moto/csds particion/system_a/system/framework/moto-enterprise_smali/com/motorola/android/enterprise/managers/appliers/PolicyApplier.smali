.class public abstract Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;
.super Ljava/lang/Object;
.source "PolicyApplier.java"


# instance fields
.field protected final mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;


# direct methods
.method public constructor <init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V
    .registers 2
    .param p1, "service"    # Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 22
    return-void
.end method


# virtual methods
.method public varargs abstract applyPolicy(Ljava/lang/String;[Ljava/lang/Object;)V
.end method
