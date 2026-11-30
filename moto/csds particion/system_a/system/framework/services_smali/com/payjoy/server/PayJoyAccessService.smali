.class public Lcom/payjoy/server/PayJoyAccessService;
.super Lcom/android/server/SystemService;
.source "PayJoyAccessService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;,
        Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;
    }
.end annotation


# static fields
.field private static final DYNAMIC_INSTALLATION:Z = true

.field private static MAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED:I = 0x0

.field private static final PAYJOY_ACCESS_SERVICE:Ljava/lang/String; = "payjoy_access_service"

.field private static final QA_COUNTRY_CODES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "PayJoyAccessService"

.field private static final UNSUPPORTED_COUNTRY_CODES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final NEW_FOREGROUND_PACKAGE_MSG:I

.field private mBlock:Lcom/payjoy/server/PayJoyDataBlock;

.field private mContext:Landroid/content/Context;

.field private mController:Landroid/app/IActivityController;

.field protected final mPayJoyHandler:Landroid/os/Handler;

.field final mReceiver:Landroid/content/BroadcastReceiver;

.field private final mService:Landroid/os/IBinder;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misValidCountryCode(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/payjoy/server/PayJoyAccessService;->isValidCountryCode(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpersistSystemCountryCodes(Lcom/payjoy/server/PayJoyAccessService;Landroid/service/persistentdata/PersistentDataBlockManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/payjoy/server/PayJoyAccessService;->persistSystemCountryCodes(Landroid/service/persistentdata/PersistentDataBlockManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPayJoySecurityRestrictions(Lcom/payjoy/server/PayJoyAccessService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/payjoy/server/PayJoyAccessService;->setPayJoySecurityRestrictions(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED()I
    .registers 1

    .line 0
    sget v0, Lcom/payjoy/server/PayJoyAccessService;->MAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED:I

    return v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 70
    const-string v0, "867400020316612"

    const-string v1, "867400020316620"

    const-string v2, "112222223333316"

    const-string v3, "112222223333324"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/payjoy/server/PayJoyAccessService;->QA_COUNTRY_CODES:Ljava/util/List;

    .line 75
    const-string v0, "000000000000000"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/payjoy/server/PayJoyAccessService;->UNSUPPORTED_COUNTRY_CODES:Ljava/util/List;

    .line 77
    const/4 v0, 0x2

    sput v0, Lcom/payjoy/server/PayJoyAccessService;->MAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;

    .line 148
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 84
    new-instance v0, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;

    invoke-direct {v0, p0}, Lcom/payjoy/server/PayJoyAccessService$PayJoyActivityController;-><init>(Lcom/payjoy/server/PayJoyAccessService;)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mController:Landroid/app/IActivityController;

    .line 85
    const/4 v0, 0x1

    iput v0, p0, Lcom/payjoy/server/PayJoyAccessService;->NEW_FOREGROUND_PACKAGE_MSG:I

    .line 116
    new-instance v0, Lcom/payjoy/server/PayJoyAccessService$1;

    invoke-direct {v0, p0}, Lcom/payjoy/server/PayJoyAccessService$1;-><init>(Lcom/payjoy/server/PayJoyAccessService;)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 357
    new-instance v0, Lcom/payjoy/server/PayJoyAccessService$2;

    invoke-direct {v0, p0}, Lcom/payjoy/server/PayJoyAccessService$2;-><init>(Lcom/payjoy/server/PayJoyAccessService;)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mService:Landroid/os/IBinder;

    .line 149
    iput-object p1, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    .line 150
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 151
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 152
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 153
    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mReceiver:Landroid/content/BroadcastReceiver;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 154
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    move-object v0, v1

    .line 155
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService;->mReceiver:Landroid/content/BroadcastReceiver;

    sget-object v4, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v7, 0x0

    move-object v5, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 158
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eqz v1, :cond_67

    .line 159
    const-string v1, "PayJoyAccessService"

    const-string v2, "my looper is not null"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    new-instance v1, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;-><init>(Lcom/payjoy/server/PayJoyAccessService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mPayJoyHandler:Landroid/os/Handler;

    goto :goto_78

    .line 163
    :cond_67
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 164
    new-instance v1, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/payjoy/server/PayJoyAccessService$PayJoyHandler;-><init>(Lcom/payjoy/server/PayJoyAccessService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mPayJoyHandler:Landroid/os/Handler;

    .line 165
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 167
    :goto_78
    return-void
.end method

.method static synthetic access$000(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Landroid/os/IBinder;
    .registers 3
    .param p0, "x0"    # Lcom/payjoy/server/PayJoyAccessService;
    .param p1, "x1"    # Ljava/lang/String;

    .line 64
    invoke-virtual {p0, p1}, Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Landroid/os/IBinder;
    .registers 3
    .param p0, "x0"    # Lcom/payjoy/server/PayJoyAccessService;
    .param p1, "x1"    # Ljava/lang/String;

    .line 64
    invoke-virtual {p0, p1}, Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method private computeLuhnSum(Ljava/lang/String;)I
    .registers 7
    .param p1, "digitString"    # Ljava/lang/String;

    .line 341
    const/4 v0, 0x0

    .line 342
    .local v0, "sum":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 343
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v2

    .line 344
    .local v2, "digit":I
    rem-int/lit8 v3, v1, 0x2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1d

    .line 346
    mul-int/lit8 v2, v2, 0x2

    .line 347
    const/16 v3, 0xa

    if-lt v2, v3, :cond_1d

    .line 348
    add-int/lit8 v2, v2, -0x9

    .line 351
    :cond_1d
    add-int/2addr v0, v2

    .line 342
    .end local v2    # "digit":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_21
    nop

    .line 353
    .end local v1    # "i":I
    rem-int/lit8 v1, v0, 0xa

    return v1
.end method

.method private getDeviceCountryCode(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 6
    .param p1, "manager"    # Landroid/telephony/TelephonyManager;
    .param p2, "slot"    # I

    .line 321
    const/4 v0, 0x0

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-lt p2, v1, :cond_a

    :cond_9
    goto :goto_49

    .line 324
    :cond_a
    const/4 v1, 0x0

    .line 325
    .local v1, "id":Ljava/lang/String;
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;

    move-result-object v1

    .line 326
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 327
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->getMeid(I)Ljava/lang/String;

    move-result-object v1

    .line 329
    :cond_19
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "\\d+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_28

    :cond_27
    goto :goto_48

    .line 332
    :cond_28
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xe

    if-ne v0, v2, :cond_47

    .line 333
    invoke-direct {p0, v1}, Lcom/payjoy/server/PayJoyAccessService;->computeLuhnSum(Ljava/lang/String;)I

    move-result v0

    rsub-int/lit8 v0, v0, 0xa

    rem-int/lit8 v0, v0, 0xa

    .line 334
    .local v0, "checkDigit":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 336
    .end local v0    # "checkDigit":I
    :cond_47
    return-object v1

    .line 330
    :goto_48
    return-object v0

    .line 322
    .end local v1    # "id":Ljava/lang/String;
    :goto_49
    return-object v0
.end method

.method private isPDBAllowedCountryCode(Ljava/lang/String;)Z
    .registers 3
    .param p1, "countryCode"    # Ljava/lang/String;

    .line 314
    sget-object v0, Lcom/payjoy/server/PayJoyAccessService;->QA_COUNTRY_CODES:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 315
    const/4 v0, 0x0

    return v0

    .line 317
    :cond_a
    invoke-direct {p0, p1}, Lcom/payjoy/server/PayJoyAccessService;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isValidCountryCode(Ljava/lang/String;)Z
    .registers 5
    .param p1, "countryCode"    # Ljava/lang/String;

    .line 302
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xf

    if-ne v1, v2, :cond_13

    const-string v1, "\\d{15}"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    :cond_13
    goto :goto_25

    .line 305
    :cond_14
    sget-object v1, Lcom/payjoy/server/PayJoyAccessService;->UNSUPPORTED_COUNTRY_CODES:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 306
    return v0

    .line 308
    :cond_1d
    invoke-direct {p0, p1}, Lcom/payjoy/server/PayJoyAccessService;->computeLuhnSum(Ljava/lang/String;)I

    move-result v1

    .line 309
    .local v1, "luhnSum":I
    if-nez v1, :cond_24

    const/4 v0, 0x1

    :cond_24
    return v0

    .line 303
    .end local v1    # "luhnSum":I
    :goto_25
    return v0
.end method

.method private persistSystemCountryCodes(Landroid/service/persistentdata/PersistentDataBlockManager;)V
    .registers 10
    .param p1, "manager"    # Landroid/service/persistentdata/PersistentDataBlockManager;

    .line 269
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/payjoy/server/PayJoyDataBlock;->readDeviceIdentifier(I)Ljava/lang/String;

    move-result-object v0

    .line 270
    .local v0, "countryCode":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/payjoy/server/PayJoyAccessService;->isPDBAllowedCountryCode(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 275
    return-void

    .line 277
    :cond_e
    const-string v1, "System countryCode hasn\'t been persisted!"

    const-string v2, "PayJoyAccessService"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    .line 279
    const-string v3, "phone"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 280
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    if-nez v1, :cond_27

    .line 281
    const-string v3, "TelephonyManager is null..."

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    return-void

    .line 287
    :cond_27
    const/4 v3, 0x0

    .line 288
    .local v3, "slot":I
    sget v4, Lcom/payjoy/server/PayJoyAccessService;->MAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED:I

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 290
    .local v4, "max":I
    :goto_32
    if-ge v3, v4, :cond_5b

    .line 291
    invoke-direct {p0, v1, v3}, Lcom/payjoy/server/PayJoyAccessService;->getDeviceCountryCode(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v5

    .line 292
    .local v5, "systemReportedCountryCode":Ljava/lang/String;
    invoke-direct {p0, v5}, Lcom/payjoy/server/PayJoyAccessService;->isPDBAllowedCountryCode(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_44

    .line 293
    iget-object v6, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v6, v5, v3}, Lcom/payjoy/server/PayJoyDataBlock;->writeDeviceIdentifier(Ljava/lang/String;I)I

    goto :goto_58

    .line 295
    :cond_44
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "system countryCode is not valid "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    :goto_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    .line 299
    .end local v5    # "systemReportedCountryCode":Ljava/lang/String;
    :cond_5b
    return-void
.end method

.method private setPayJoySecurityRestrictions(Z)V
    .registers 5
    .param p1, "payJoyControlled"    # Z

    .line 255
    :try_start_0
    const-string v0, "user"

    invoke-virtual {p0, v0}, Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    check-cast v0, Landroid/os/IUserManager;

    .line 256
    .local v0, "userManager":Landroid/os/IUserManager;
    const-string v1, "no_safe_boot"

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Landroid/os/IUserManager;->setUserRestriction(Ljava/lang/String;ZI)V

    .line 257
    const-string v1, "no_add_user"

    invoke-interface {v0, v1, p1, v2}, Landroid/os/IUserManager;->setUserRestriction(Ljava/lang/String;ZI)V

    .line 258
    const-string v1, "no_debugging_features"

    invoke-interface {v0, v1, p1, v2}, Landroid/os/IUserManager;->setUserRestriction(Ljava/lang/String;ZI)V

    .line 259
    const-string v1, "no_user_switch"

    invoke-interface {v0, v1, p1, v2}, Landroid/os/IUserManager;->setUserRestriction(Ljava/lang/String;ZI)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1e

    .line 262
    .end local v0    # "userManager":Landroid/os/IUserManager;
    goto :goto_26

    .line 260
    :catch_1e
    move-exception v0

    .line 261
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "PayJoyAccessService"

    const-string v2, "managePayJoySecurityPolicies failed "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_26
    return-void
.end method


# virtual methods
.method public initializePayJoyDataBlock()V
    .registers 6

    .line 210
    new-instance v0, Lcom/payjoy/server/PayJoyDataBlockV3;

    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/payjoy/server/PayJoyDataBlockV3;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    .line 211
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->isInitialized()Z

    move-result v0

    const-string v1, "PayJoyAccessService"

    if-eqz v0, :cond_1a

    .line 212
    const-string v0, "PDB on V3 is initialized in Frp"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    return-void

    .line 216
    :cond_1a
    new-instance v0, Lcom/payjoy/server/PayJoyDataBlockV4;

    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v3, v2}, Lcom/payjoy/server/PayJoyDataBlockV4;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    .line 217
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 218
    const-string v0, "PDB on V4 is initialized in Frp"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    return-void

    .line 222
    :cond_31
    new-instance v0, Lcom/payjoy/server/PayJoyDataBlockV4;

    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4}, Lcom/payjoy/server/PayJoyDataBlockV4;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    .line 224
    :try_start_3b
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 225
    const-string v0, "PDB on V4 is initialized in RPMB"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Lcom/payjoy/server/AccessException; {:try_start_3b .. :try_end_48} :catch_49

    .line 226
    return-void

    .line 228
    :catch_49
    move-exception v0

    goto :goto_a9

    .line 234
    :cond_4b
    nop

    .line 235
    const-string v0, "PDB is not initialized, RPMB"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    new-instance v0, Lcom/payjoy/server/PayJoyDataBlockV4;

    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v3, v4}, Lcom/payjoy/server/PayJoyDataBlockV4;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    .line 240
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0, v2}, Lcom/payjoy/server/PayJoyDataBlock;->readDeviceIdentifier(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/payjoy/server/PayJoyAccessService;->isPDBAllowedCountryCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 241
    const-string v0, "initialize without wiping"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    iget-byte v2, v2, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    invoke-virtual {v0, v2}, Lcom/payjoy/server/PayJoyDataBlock;->writeVersionCode(B)I

    .line 243
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->writeMagicNumber()I

    goto :goto_84

    .line 246
    :cond_7a
    const-string v0, "initialize with wiping"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->initialize()V

    .line 249
    :goto_84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PayJoyDataBlockVersion "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    iget-byte v2, v2, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Location "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    iget v2, v2, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    return-void

    .line 228
    :goto_a9
    nop

    .line 230
    .local v0, "e":Lcom/payjoy/server/AccessException;
    const-string v3, "PDB is not initialized, FRP"

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    new-instance v1, Lcom/payjoy/server/PayJoyDataBlockV4;

    iget-object v3, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v3, v2}, Lcom/payjoy/server/PayJoyDataBlockV4;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    .line 232
    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v1}, Lcom/payjoy/server/PayJoyDataBlock;->initialize()V

    .line 233
    return-void
.end method

.method public onBootPhase(I)V
    .registers 9
    .param p1, "phase"    # I

    .line 180
    invoke-super {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Boot phase "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PayJoyAccessService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService;->mContext:Landroid/content/Context;

    .line 183
    const-string v2, "persistent_data_block"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/persistentdata/PersistentDataBlockManager;

    .line 184
    .local v0, "manager":Landroid/service/persistentdata/PersistentDataBlockManager;
    if-nez v0, :cond_2b

    .line 185
    const-string v2, "Cannot get persistent manager"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return-void

    .line 188
    :cond_2b
    const/16 v2, 0x226

    if-ne p1, v2, :cond_69

    .line 190
    :try_start_2f
    invoke-virtual {p0}, Lcom/payjoy/server/PayJoyAccessService;->initializePayJoyDataBlock()V

    .line 191
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService;->mBlock:Lcom/payjoy/server/PayJoyDataBlock;

    invoke-virtual {v2}, Lcom/payjoy/server/PayJoyDataBlock;->readPayJoyControlFlag()I

    move-result v2

    .line 192
    .local v2, "state":I
    const-class v3, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerInternal;

    .line 193
    .local v3, "localService":Lcom/android/server/pm/UserManagerInternal;
    const/4 v4, 0x1

    if-ne v2, v4, :cond_4c

    .line 194
    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerInternal;->removeAllUsers()V

    .line 195
    invoke-direct {p0, v4}, Lcom/payjoy/server/PayJoyAccessService;->setPayJoySecurityRestrictions(Z)V

    goto :goto_58

    .line 202
    .end local v2    # "state":I
    .end local v3    # "localService":Lcom/android/server/pm/UserManagerInternal;
    :catch_4a
    move-exception v2

    goto :goto_63

    .line 196
    .restart local v2    # "state":I
    .restart local v3    # "localService":Lcom/android/server/pm/UserManagerInternal;
    :cond_4c
    if-nez v2, :cond_58

    .line 197
    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerInternal;->removeAllUsers()V

    .line 198
    iget-object v5, p0, Lcom/payjoy/server/PayJoyAccessService;->mService:Landroid/os/IBinder;

    check-cast v5, Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v5, v4}, Lcom/payjoy/service/IPayJoyAccessService;->setPayJoyControlState(I)I

    .line 200
    :cond_58
    :goto_58
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v4

    .line 201
    .local v4, "am":Landroid/app/IActivityManager;
    iget-object v5, p0, Lcom/payjoy/server/PayJoyAccessService;->mController:Landroid/app/IActivityController;

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Landroid/app/IActivityManager;->setActivityController(Landroid/app/IActivityController;Z)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_62} :catch_4a

    .line 204
    .end local v2    # "state":I
    .end local v3    # "localService":Lcom/android/server/pm/UserManagerInternal;
    .end local v4    # "am":Landroid/app/IActivityManager;
    goto :goto_69

    .line 202
    :goto_63
    nop

    .line 203
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "onBootPhase: failed. Exception e = "

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_69
    :goto_69
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 172
    :try_start_0
    const-string v0, "payjoy_access_service"

    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService;->mService:Landroid/os/IBinder;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    .line 175
    goto :goto_10

    .line 173
    :catch_8
    move-exception v0

    .line 174
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "PayJoyAccessService"

    const-string v2, "onStart: failed. Exception e="

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10
    return-void
.end method
