.class public Lcom/android/internal/telephony/imsphone/ImsPhone$SS;
.super Ljava/lang/Object;
.source "ImsPhone.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/imsphone/ImsPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SS"
.end annotation


# instance fields
.field blacklist mCfAction:I

.field public blacklist mCfReason:I

.field blacklist mClirMode:I

.field public blacklist mDialingNumber:Ljava/lang/String;

.field blacklist mEnable:Z

.field blacklist mFacility:Ljava/lang/String;

.field blacklist mLockState:Z

.field public blacklist mOnComplete:Landroid/os/Message;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field blacklist mPassword:Ljava/lang/String;

.field public blacklist mServiceClass:I

.field blacklist mTimerSeconds:I


# direct methods
.method constructor blacklist <init>(IILandroid/os/Message;)V
    .registers 4

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 442
    iput p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mCfReason:I

    .line 443
    iput p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 444
    iput-object p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(IILjava/lang/String;IILandroid/os/Message;)V
    .registers 7

    .line 449
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 450
    iput p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mCfAction:I

    .line 451
    iput p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mCfReason:I

    .line 452
    iput-object p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mDialingNumber:Ljava/lang/String;

    .line 453
    iput p4, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 454
    iput p5, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mTimerSeconds:I

    .line 455
    iput-object p6, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(ILandroid/os/Message;)V
    .registers 3

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 429
    iput p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mClirMode:I

    .line 430
    iput-object p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Message;)V
    .registers 2

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V
    .registers 5

    .line 459
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 460
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mFacility:Ljava/lang/String;

    .line 461
    iput-object p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mPassword:Ljava/lang/String;

    .line 462
    iput p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 463
    iput-object p4, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;ZLjava/lang/String;ILandroid/os/Message;)V
    .registers 6

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mFacility:Ljava/lang/String;

    .line 470
    iput-boolean p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mLockState:Z

    .line 471
    iput-object p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mPassword:Ljava/lang/String;

    .line 472
    iput p4, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 473
    iput-object p5, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method

.method constructor blacklist <init>(ZILandroid/os/Message;)V
    .registers 4

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 435
    iput-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mEnable:Z

    .line 436
    iput p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 437
    iput-object p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    return-void
.end method
