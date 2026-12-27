.class public final Lio/github/usama6878786/hypervolumefine/VolumeFineModule;
.super Lio/github/libxposed/api/XposedModule;
.source "VolumeFineModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;
    }
.end annotation


# static fields
.field private static final ACTION_CONFIG:Ljava/lang/String; = "io.github.usama6878786.hypervolumefine.ACTION_CONFIG"

.field private static final CONFIG_PERMISSION:Ljava/lang/String; = "io.github.usama6878786.hypervolumefine.permission.CONFIG"

.field private static final DEF_COARSE:I = 0x4

.field private static final DEF_DEBUG:I = 0x0

.field private static final DEF_ENABLED:I = 0x1

.field private static final DEF_FINE:I = 0x1

.field private static final DEF_SNAP:I = 0x2

.field private static final DEF_STEPS:I = 0x0

.field private static final DEF_STREAMS:Ljava/lang/String; = "3"

.field private static final DEF_THRESHOLD:I = 0x1e

.field private static final DEVICE_OUT_DEFAULT:I = 0x40000000

.field private static final KEY_COARSE:Ljava/lang/String; = "volume_fine_coarse"

.field private static final KEY_DEBUG:Ljava/lang/String; = "volume_fine_debug"

.field private static final KEY_ENABLED:Ljava/lang/String; = "volume_fine_enabled"

.field private static final KEY_FINE:Ljava/lang/String; = "volume_fine_fine"

.field private static final KEY_SHOW_NUMBER:Ljava/lang/String; = "volume_fine_show_number"

.field private static final KEY_SNAP:Ljava/lang/String; = "volume_fine_snap"

.field private static final KEY_STEPS:Ljava/lang/String; = "volume_fine_steps"

.field private static final KEY_STREAMS:Ljava/lang/String; = "volume_fine_streams"

.field private static final KEY_THRESHOLD:Ljava/lang/String; = "volume_fine_threshold"

.field private static final MODULE_PKG:Ljava/lang/String; = "io.github.usama6878786.hypervolumefine"

.field private static final PROP_MEDIA_VOL_STEPS:Ljava/lang/String; = "ro.config.media_vol_steps"

.field private static final PROP_VENDOR_MEDIA_VOL_STEPLESS:Ljava/lang/String; = "ro.vendor.audio.media_vol_stepless"

.field private static final STEP_UNIT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "VolumeFine"


# instance fields
.field private fIndexMap:Ljava/lang/reflect/Field;

.field private fIndexMax:Ljava/lang/reflect/Field;

.field private fStreamType:Ljava/lang/reflect/Field;

.field private mConfig:Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

.field private mConfigAt:J

.field private mMaxStreamVolume:Ljava/lang/Object;

.field private mPatched:Z

.field private volatile mReceiverRegistered:Z

.field private mResolver:Landroid/content/ContentResolver;

.field private mStreamsCache:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mStreamsRaw:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$9n-_aS6FThNgqvFOfMPy-wQcAnU(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->handleAdjustIndex(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpersist(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Landroid/content/Intent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->persist(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    return-void
.end method

.method private applyStepCount()V
    .locals 8

    .line 420
    iget-boolean v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mPatched:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 423
    iput-boolean v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mPatched:Z

    .line 424
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v0

    .line 425
    iget-boolean v1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-eqz v1, :cond_6

    iget v1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    if-nez v1, :cond_1

    goto :goto_1

    .line 428
    :cond_1
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mMaxStreamVolume:Ljava/lang/Object;

    if-nez v1, :cond_2

    goto :goto_1

    .line 431
    :cond_2
    check-cast v1, [I

    .line 432
    iget-object v2, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 433
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ltz v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    array-length v5, v1

    if-lt v4, v5, :cond_4

    goto :goto_0

    .line 436
    :cond_4
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget v4, v1, v4

    .line 437
    iget v5, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    if-lez v5, :cond_3

    iget v5, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    if-ne v5, v4, :cond_5

    goto :goto_0

    .line 440
    :cond_5
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget v6, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    aput v6, v1, v5

    .line 441
    iget v5, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "stream "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " volume steps: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    const-string v5, "VolumeFine"

    invoke-virtual {p0, v4, v5, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    :goto_1
    return-void
.end method

.method private static clamp(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    return p1

    :cond_0
    if-le p0, p2, :cond_1

    return p2

    :cond_1
    return p0
.end method

.method private declared-synchronized config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;
    .locals 9

    monitor-enter p0

    .line 611
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    .line 612
    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfig:Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    if-eqz v2, :cond_0

    iget-wide v3, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfigAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v3, v0, v3

    const-wide/16 v5, 0x320

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    .line 613
    monitor-exit p0

    return-object v2

    .line 615
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->resolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-direct {p0, v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->readKeysOneByOne(Landroid/content/ContentResolver;)Ljava/util/Map;

    move-result-object v2

    .line 616
    new-instance v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule-IA;)V

    .line 617
    const-string v4, "volume_fine_enabled"

    const/4 v5, 0x1

    invoke-static {v2, v4, v5}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v6

    :goto_0
    iput-boolean v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    .line 618
    const-string v4, "volume_fine_steps"

    invoke-static {v2, v4, v6}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    const/16 v7, 0x96

    if-lez v4, :cond_2

    const/16 v8, 0xf

    .line 619
    invoke-static {v4, v8, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v6

    :goto_1
    invoke-static {v4}, Lio/github/usama6878786/hypervolumefine/CurveGuard;->steps(I)I
    move-result v4

    iput v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    .line 620
    const-string v4, "volume_fine_threshold"

    const/16 v8, 0x1e

    invoke-static {v2, v4, v8}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4, v6, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I

    move-result v4

    iput v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->threshold:I

    .line 621
    const-string v4, "volume_fine_fine"

    invoke-static {v2, v4, v5}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    const/4 v7, 0x6

    invoke-static {v4, v5, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I

    move-result v4

    iput v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->fine:I

    .line 622
    const-string v4, "volume_fine_coarse"

    const/4 v7, 0x4

    invoke-static {v2, v4, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    const/16 v7, 0xa

    invoke-static {v4, v5, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I

    move-result v4

    iput v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->coarse:I

    .line 623
    const-string v4, "volume_fine_snap"

    const/4 v8, 0x2

    invoke-static {v2, v4, v8}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4, v5, v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I

    move-result v4

    iput v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->snap:I

    .line 624
    const-string v4, "volume_fine_debug"

    invoke-static {v2, v4, v6}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->intOf(Ljava/util/Map;Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    move v5, v6

    :goto_2
    iput-boolean v5, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->debug:Z

    .line 625
    const-string v4, "volume_fine_streams"

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "volume_fine_streams"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_3

    :cond_4
    const-string v2, "3"

    .line 626
    :goto_3
    invoke-direct {p0, v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->parseStreams(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    .line 627
    iput-object v3, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfig:Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    .line 628
    iput-wide v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfigAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 629
    monitor-exit p0

    return-object v3

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private static configuredStep(Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;IIZ)I
    .locals 1

    .line 499
    iget v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->threshold:I

    mul-int/lit8 v0, v0, 0xa

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-eqz p3, :cond_1

    if-ge p1, p2, :cond_0

    .line 502
    iget p0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->fine:I

    mul-int/lit8 p0, p0, 0xa

    sub-int/2addr p2, p1

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_0
    iget p0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->coarse:I

    mul-int/lit8 p0, p0, 0xa

    return p0

    :cond_1
    if-gt p1, p2, :cond_2

    .line 505
    iget p0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->fine:I

    neg-int p0, p0

    mul-int/lit8 p0, p0, 0xa

    return p0

    :cond_2
    iget p0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->coarse:I

    mul-int/lit8 p0, p0, 0xa

    sub-int/2addr p1, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private doRegisterConfigReceiver()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 197
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->systemContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 201
    new-instance v2, Landroid/content/IntentFilter;

    const-string v1, "io.github.usama6878786.hypervolumefine.ACTION_CONFIG"

    invoke-direct {v2, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 202
    new-instance v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;

    invoke-direct {v1, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    .line 218
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x2

    .line 219
    const-string v3, "io.github.usama6878786.hypervolumefine.permission.CONFIG"

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    goto :goto_0

    .line 221
    :cond_0
    const-string v3, "io.github.usama6878786.hypervolumefine.permission.CONFIG"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 223
    :goto_0
    invoke-static {v0},Lio/github/usama6878786/hypervolumefine/SpeakerTrim;->start(Landroid/content/Context;)V
    const-string v0, "VolumeFine"

    const-string v1, "config receiver registered"

    const/4 v2, 0x4

    invoke-virtual {p0, v2, v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 199
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no system context"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private declared-synchronized ensureConfigReceiver()V
    .locals 4

    const-string v0, "register config receiver failed: "

    monitor-enter p0

    .line 169
    :try_start_0
    iget-boolean v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mReceiverRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    .line 170
    monitor-exit p0

    return-void

    .line 173
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->doRegisterConfigReceiver()V

    const/4 v1, 0x1

    .line 174
    iput-boolean v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mReceiverRegistered:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 176
    :try_start_2
    const-string v2, "VolumeFine"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p0, v1, v2, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 178
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 605
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    .line 606
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-object p0
.end method

.method private getInt(Ljava/lang/String;I)I
    .locals 1

    .line 692
    :try_start_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->resolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 696
    :cond_0
    invoke-static {v0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :goto_0
    return p2
.end method

.method private getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 704
    :try_start_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->resolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 708
    :cond_0
    invoke-static {v0, p1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    :catchall_0
    :goto_0
    return-object p2
.end method

.method private handleAdjustIndex(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "step cur="

    const/4 v1, 0x0

    .line 448
    :try_start_0
    invoke-interface {p1, v1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    .line 449
    instance-of v3, v2, Ljava/lang/Integer;

    if-nez v3, :cond_0

    .line 450
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 452
    :cond_0
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_a

    .line 453
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0x78

    if-le v3, v4, :cond_1

    goto/16 :goto_0

    .line 456
    :cond_1
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v3

    .line 457
    iget-boolean v4, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-nez v4, :cond_2

    .line 458
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 460
    :cond_2
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v4

    .line 461
    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fStreamType:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    .line 462
    iget-object v6, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 463
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 465
    :cond_3
    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMap:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 466
    instance-of v6, v5, Landroid/util/SparseIntArray;

    if-nez v6, :cond_4

    .line 467
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 469
    :cond_4
    check-cast v5, Landroid/util/SparseIntArray;

    const/4 v6, 0x1

    .line 470
    invoke-interface {p1, v6}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/high16 v9, -0x80000000

    .line 471
    invoke-virtual {v5, v8, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    if-ne v8, v9, :cond_5

    const/high16 v8, 0x40000000    # 2.0f

    .line 473
    invoke-virtual {v5, v8, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    .line 475
    :cond_5
    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    if-gtz v4, :cond_6

    .line 477
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_6
    if-lez v2, :cond_7

    move v1, v6

    .line 480
    :cond_7
    invoke-static {v3, v8, v4, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->configuredStep(Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;IIZ)I

    move-result v1

    if-ne v1, v2, :cond_8

    .line 482
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 484
    :cond_8
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    invoke-interface {p1, v5}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x3

    invoke-interface {p1, v6}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v9

    filled-new-array {v4, v7, v5, v9}, [Ljava/lang/Object;

    move-result-object v4

    .line 485
    iget-boolean v3, v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->debug:Z

    if-eqz v3, :cond_9

    .line 486
    const-string v3, "VolumeFine"

    div-int/lit8 v8, v8, 0xa

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (internal units)"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v6, v3, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 495
    :cond_9
    invoke-interface {p1, v4}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 454
    :cond_a
    :goto_0
    :try_start_1
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    .line 490
    :catchall_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private hookA2dpSafeVolumeLimit(Ljava/lang/ClassLoader;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 559
    const-string v0, "com.android.server.audio.SoundDoseHelper"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 560
    const-string v2, "com.android.server.audio.AudioService"

    invoke-static {v2, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 561
    const-string v1, "mAudioService"

    invoke-static {v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 562
    const-string v1, "mEnableCsd"

    invoke-static {v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 563
    const-string v1, "mAvrcpAbsVolSupported"

    invoke-static {p1, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 564
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getVssForStreamOrDefault"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    const/4 p1, 0x1

    .line 565
    invoke-virtual {v7, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 566
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "safeMediaVolumeIndex"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 567
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 568
    invoke-virtual {p0, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v2, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda3;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda3;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 590
    const-string p1, "VolumeFine"

    const-string v0, "A2DP safe volume limit hook installed"

    const/4 v1, 0x4

    invoke-virtual {p0, v1, p1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hookA2dpSafeVolumeTarget(Ljava/lang/ClassLoader;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 509
    const-string v0, "com.android.server.audio.SoundDoseHelper"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 510
    const-string v2, "com.android.server.audio.AudioService"

    invoke-static {v2, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 511
    const-string v2, "mAudioService"

    invoke-static {v0, v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 512
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getVssForStreamOrDefault"

    invoke-virtual {p1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 513
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isFixedVolumeDevice"

    invoke-virtual {p1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 514
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isFullVolumeDevice"

    invoke-virtual {p1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 515
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getIndex"

    invoke-virtual {p1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 516
    filled-new-array {v8, v6, v7, v9}, [Ljava/lang/reflect/Method;

    move-result-object p1

    :goto_0
    const/4 v2, 0x1

    const/4 v10, 0x4

    if-ge v1, v10, :cond_0

    aget-object v3, p1, v1

    .line 517
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 519
    :cond_0
    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {p1, v1, v3, v4}, [Ljava/lang/Class;

    move-result-object p1

    const-string v1, "raiseVolumeDisplaySafeMediaVolume"

    invoke-virtual {v0, v1, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 521
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 522
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v3, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda1;

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda1;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    invoke-interface {p1, v3}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 551
    const-string p1, "VolumeFine"

    const-string v0, "A2DP safe volume target hook installed"

    invoke-virtual {p0, v10, p1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hookAbsoluteSet(Ljava/lang/ClassLoader;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 330
    const-string v0, "com.android.server.audio.AudioService"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 334
    :try_start_0
    const-string v2, "setStreamVolume"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v6, "android.media.AudioDeviceAttributes"

    .line 335
    invoke-static {v6, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v3 .. v12}, [Ljava/lang/Class;

    move-result-object p1

    .line 334
    invoke-virtual {v0, v2, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x4

    goto :goto_0

    .line 339
    :catch_0
    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    filled-new-array {p1, v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object p1

    const-string v1, "setStreamVolumeWithAttribution"

    invoke-virtual {v0, v1, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x3

    :goto_0
    const/4 v1, 0x1

    .line 343
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 345
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v1

    .line 346
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const v2, 0x7fffffff

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v2, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;II)V

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void
.end method

.method private hookAudioServiceCtor(Ljava/lang/ClassLoader;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 258
    const-string v0, "com.android.server.audio.AudioService"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 259
    const-string v0, "MAX_STREAM_VOLUME"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x1

    .line 260
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v3, 0x0

    .line 261
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mMaxStreamVolume:Ljava/lang/Object;

    .line 264
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v4, p1, v1

    .line 265
    invoke-virtual {v4}, Ljava/lang/reflect/Constructor;->getParameterCount()I

    move-result v5

    const/4 v6, 0x4

    if-le v5, v6, :cond_0

    move-object v3, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v3, :cond_2

    .line 273
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 274
    invoke-virtual {p0, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->deoptimize(Ljava/lang/reflect/Executable;)Z

    .line 275
    invoke-virtual {p0, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const v0, 0x7fffffff

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda2;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void

    .line 271
    :cond_2
    new-instance p1, Ljava/lang/NoSuchMethodException;

    const-string v0, "AudioService constructor"

    invoke-direct {p1, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private hookHalVolume(Ljava/lang/ClassLoader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 398
    const-string v0, "com.android.server.audio.AudioSystemAdapter"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 399
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 400
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "setStreamVolumeIndexAS"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_0

    const/4 p1, 0x1

    .line 401
    invoke-virtual {v2, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 402
    invoke-virtual {p0, v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const/high16 v0, -0x80000000

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda4;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private hookMiStep(Ljava/lang/ClassLoader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 398
    const-string v0, "com.android.server.audio.AudioServiceStubImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 399
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 400
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getMusicVolumeStep"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    const/4 p1, 0x1

    .line 401
    invoke-virtual {v2, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 402
    invoke-virtual {p0, v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const/high16 v0, -0x80000000

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$MiStep;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$MiStep;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private hookIndexFactors(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 379
    const-string v0, "com.android.server.audio.AudioService$VolumeStreamState"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 380
    const-string v0, "updateIndexFactors"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x1

    .line 381
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 382
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    .line 383
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fStreamType:Ljava/lang/reflect/Field;

    .line 384
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const/high16 v2, -0x80000000

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v2, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda7;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void
.end method

.method private hookVolumeStepsProperty(Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 287
    const-string v0, "android.os.SystemProperties"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 288
    const-class v0, Ljava/lang/String;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getInt"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x1

    .line 289
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 290
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const v0, 0x7fffffff

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda8;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void
.end method

.method private hookVolumeStreamState(Ljava/lang/ClassLoader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 313
    const-string v0, "com.android.server.audio.AudioService$VolumeStreamState"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 314
    const-string v0, "mStreamType"

    invoke-static {p1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fStreamType:Ljava/lang/reflect/Field;

    .line 315
    const-string v0, "mIndexMap"

    invoke-static {p1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMap:Ljava/lang/reflect/Field;

    .line 316
    const-string v0, "mIndexMax"

    invoke-static {p1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    .line 318
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "adjustIndex"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x1

    .line 319
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 321
    :try_start_0
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->deoptimize(Ljava/lang/reflect/Executable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 323
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "deoptimize adjustIndex failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    const-string v2, "VolumeFine"

    invoke-virtual {p0, v1, v2, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 325
    :goto_0
    invoke-virtual {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const v0, 0x7fffffff

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda6;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void
.end method

.method private static intOf(Ljava/util/Map;Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation

    .line 652
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    goto :goto_0

    .line 657
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :goto_0
    return p2
.end method

.method private static isA2dpDevice(I)Z
    .locals 1

    const/16 v0, 0x80

    if-eq p0, v0, :cond_1

    const/16 v0, 0x100

    if-eq p0, v0, :cond_1

    const/16 v0, 0x200

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private parseStreams(Ljava/lang/String;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 665
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mStreamsRaw:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mStreamsCache:Ljava/util/Set;

    if-eqz v0, :cond_0

    return-object v0

    .line 668
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_2

    .line 670
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 671
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 672
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 676
    :cond_1
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 681
    :cond_2
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mStreamsRaw:Ljava/lang/String;

    .line 682
    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mStreamsCache:Ljava/util/Set;

    return-object v0
.end method

.method private declared-synchronized persist(Landroid/content/Intent;)Z
    .locals 12

    monitor-enter p0

    .line 228
    :try_start_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->resolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 230
    monitor-exit p0

    return v1

    .line 233
    :cond_0
    :try_start_1
    const-string v2, "volume_fine_enabled"

    const-string v3, "volume_fine_steps"

    const-string v4, "volume_fine_threshold"

    const-string v5, "volume_fine_fine"

    const-string v6, "volume_fine_coarse"

    const-string v7, "volume_fine_snap"

    const-string v8, "volume_fine_show_number"

    const-string v9, "volume_fine_debug"

    const-string v10, "volume_fine_drag_haptic"

    const-string v11, "volume_fine_high_warning"
    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v2

    .line 235
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    move v5, v1

    :goto_0
    array-length v6, v2

    if-ge v5, v6, :cond_2

    .line 236
    aget-object v6, v2, v5

    .line 237
    invoke-virtual {p1, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 240
    :cond_1
    invoke-virtual {p1, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    .line 241
    invoke-static {v0, v6, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v8

    and-int/2addr v4, v8

    .line 242
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x3d

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 244
    :cond_2
    const-string v2, "clear_legacy_streams"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 245
    const-string p1, "volume_fine_streams"

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    and-int/2addr v4, p1

    .line 246
    const-string p1, "clear "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "volume_fine_streams"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    :cond_3
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfig:Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    if-eqz p1, :cond_4

    .line 249
    iput-object v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mConfig:Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    :cond_4
    if-eqz v4, :cond_5

    const/4 p1, 0x4

    goto :goto_2

    :cond_5
    const/4 p1, 0x5

    .line 251
    :goto_2
    const-string v0, "VolumeFine"

    if-eqz v4, :cond_6

    const-string v1, "config saved: "

    goto :goto_3

    :cond_6
    const-string v1, "config write incomplete: "

    :goto_3
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 252
    monitor-exit p0

    return v4

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private readKeysOneByOne(Landroid/content/ContentResolver;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 633
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_0

    goto :goto_1

    .line 637
    :cond_0
    const-string v8, "volume_fine_debug"

    const-string v9, "volume_fine_show_number"

    const-string v1, "volume_fine_enabled"

    const-string v2, "volume_fine_steps"

    const-string v3, "volume_fine_threshold"

    const-string v4, "volume_fine_fine"

    const-string v5, "volume_fine_coarse"

    const-string v6, "volume_fine_snap"

    const-string v7, "volume_fine_streams"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x9

    if-ge v2, v3, :cond_2

    .line 639
    aget-object v3, v1, v2

    .line 641
    :try_start_0
    invoke-static {p1, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 643
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private resolver()Landroid/content/ContentResolver;
    .locals 1

    .line 730
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mResolver:Landroid/content/ContentResolver;

    if-eqz v0, :cond_0

    return-object v0

    .line 733
    :cond_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->systemContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 737
    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mResolver:Landroid/content/ContentResolver;

    return-object v0
.end method

.method private static snap(III)I
    .locals 1

    if-lez p0, :cond_2

    if-lt p0, p2, :cond_0

    goto :goto_0

    .line 597
    :cond_0
    div-int v0, p0, p1

    mul-int/2addr v0, p1

    add-int/2addr p1, v0

    .line 598
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-int p2, p0, v0

    sub-int p0, p1, p0

    if-ge p2, p0, :cond_1

    return v0

    :cond_1
    return p1

    :cond_2
    :goto_0
    return p0
.end method

.method private startReceiverRetry()V
    .locals 3

    .line 182
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda5;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    const-string v2, "VolumeFineCfg"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 193
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private systemContext()Landroid/content/Context;
    .locals 4

    const/4 v0, 0x0

    .line 717
    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 718
    const-string v2, "currentActivityThread"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    return-object v0

    .line 722
    :cond_0
    const-string v3, "getSystemContext"

    invoke-virtual {v1, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v1

    .line 724
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cannot get system context: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    const-string v3, "VolumeFine"

    invoke-virtual {p0, v2, v3, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method debugEnabled()Z
    .locals 1

    .line 114
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v0

    iget-boolean v0, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->debug:Z

    return v0
.end method

.method synthetic lambda$hookA2dpSafeVolumeLimit$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 569
    invoke-interface {p5}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x0

    .line 571
    invoke-interface {p5, v2}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->isA2dpDevice(I)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 575
    :cond_0
    :try_start_0
    invoke-interface {p5}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p5

    .line 576
    invoke-virtual {p1, p5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 577
    invoke-virtual {p2, p5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p3, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p2, 0x3

    .line 580
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p4, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 581
    iget-object p2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    div-int/lit8 p1, p1, 0xa

    const/16 p2, 0xf

    if-lt p1, p2, :cond_2

    const/16 p2, 0x96

    if-gt p1, p2, :cond_2

    mul-int/2addr v1, p1

    .line 583
    div-int/lit8 v1, v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 586
    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Could not resolve A2DP safe volume limit: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x5

    const-string p3, "VolumeFine"

    invoke-virtual {p0, p2, p3, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-object v0
.end method

.method synthetic lambda$hookA2dpSafeVolumeTarget$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 523
    invoke-interface {p6, v0}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    .line 524
    invoke-interface {p6, v2}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-ne v1, v4, :cond_3

    .line 525
    invoke-static {v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->isA2dpDevice(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    .line 528
    invoke-interface {p6, v1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 531
    :try_start_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v5

    .line 532
    iget-boolean v6, v5, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-eqz v6, :cond_1

    iget-object v6, v5, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 533
    invoke-interface {p6}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 534
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p2, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1

    .line 535
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1

    .line 536
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p4, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 537
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p5, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 538
    iget-object p3, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->fIndexMax:Ljava/lang/reflect/Field;

    invoke-virtual {p3, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    sub-int p3, v3, p2

    if-lez p1, :cond_1

    if-lez p3, :cond_1

    const/16 p4, 0x78

    if-gt p3, p4, :cond_1

    .line 541
    invoke-static {v5, p2, p1, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->configuredStep(Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;IIZ)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr p2, p1

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 546
    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Could not resolve A2DP volume target: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x5

    const-string p3, "VolumeFine"

    invoke-virtual {p0, p2, p3, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    move p2, v3

    :goto_1
    if-ne p2, v3, :cond_2

    .line 548
    invoke-interface {p6}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    .line 549
    :cond_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p6, v4}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {v0, p1, v2, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p6, p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    return-object p1

    .line 526
    :cond_3
    :goto_3
    invoke-interface {p6}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$hookAbsoluteSet$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(IILio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 347
    const-string v0, "com.android.systemui"

    invoke-interface {p3, p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    .line 348
    invoke-interface {p3, p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Integer;

    if-eqz v0, :cond_5

    .line 349
    invoke-interface {p3, p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mMaxStreamVolume:Ljava/lang/Object;

    instance-of v0, v0, [I

    if-nez v0, :cond_0

    goto :goto_2

    .line 353
    :cond_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v0

    .line 354
    iget-boolean v2, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-eqz v2, :cond_4

    iget v2, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->snap:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_4

    iget-object v2, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 357
    :cond_1
    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mMaxStreamVolume:Ljava/lang/Object;

    check-cast v2, [I

    aget v1, v2, v1

    .line 358
    invoke-interface {p3, v3}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 359
    iget v0, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->snap:I

    invoke-static {v2, v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->snap(III)I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 361
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 363
    :cond_2
    new-array v1, p2, [Ljava/lang/Object;

    :goto_0
    if-ge p1, p2, :cond_3

    .line 365
    invoke-interface {p3, p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 367
    :cond_3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    .line 368
    invoke-interface {p3, v1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 355
    :cond_4
    :goto_1
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 351
    :cond_5
    :goto_2
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$hookAudioServiceCtor$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 277
    :try_start_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->applyStepCount()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 279
    const-string v1, "VolumeFine"

    const-string v2, "applyStepCount failed"

    const/4 v3, 0x6

    invoke-virtual {p0, v3, v1, v2, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 281
    :goto_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->ensureConfigReceiver()V

    .line 282
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$hookMiStep$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4
    sget v0,Lio/github/usama6878786/hypervolumefine/CurveGuard;->logical:I
    if-lez v0,:fallback
    const/4 v1,0
    invoke-interface {p1,v1},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2,Ljava/lang/Integer;
    invoke-virtual {v2},Ljava/lang/Integer;->intValue()I
    move-result v2
    const/4 v1,3
    if-ne v2,v1,:fallback
    const/4 v1,2
    invoke-interface {p1,v1},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2,Ljava/lang/Integer;
    invoke-virtual {v2},Ljava/lang/Integer;->intValue()I
    move-result v2
    if-ne v2,v0,:fallback
    const/4 v1,1
    invoke-static {v1},Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    return-object v1
    :fallback
    invoke-interface {p1},Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;
    move-result-object v1
    return-object v1
.end method

.method synthetic lambda$hookHalVolume$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 0
    sget v0,Lio/github/usama6878786/hypervolumefine/CurveGuard;->logical:I
    if-lez v0,:passthrough
    const/4 v1,4
    new-array v2,v1,[Ljava/lang/Object;
    const/4 v3,0
    :copy
    invoke-interface {p1,v3},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v4
    aput-object v4,v2,v3
    add-int/lit8 v3,v3,1
    if-lt v3,v1,:copy
    const/4 v3,0
    aget-object v4,v2,v3
    check-cast v4,Ljava/lang/Integer;
    invoke-virtual {v4},Ljava/lang/Integer;->intValue()I
    move-result v4
    const/4 v3,3
    if-ne v4,v3,:passthrough
    aget-object v4,v2,v3
    check-cast v4,Ljava/lang/Integer;
    invoke-virtual {v4},Ljava/lang/Integer;->intValue()I
    move-result v4
    const/4 v3,2

    :map
    const/4 v3,1
    aget-object v4,v2,v3
    check-cast v4,Ljava/lang/Integer;
    invoke-virtual {v4},Ljava/lang/Integer;->intValue()I
    move-result v4
    if-lez v4,:passthrough
    mul-int/lit8 v4,v4,30
    const/4 v5,3
    aget-object v6,v2,v5
    check-cast v6,Ljava/lang/Integer;
    invoke-virtual {v6},Ljava/lang/Integer;->intValue()I
    move-result v6
    const/4 v5,2
    if-ne v6,v5,:regular
    aget-object v6,v2,v3
    check-cast v6,Ljava/lang/Integer;
    invoke-virtual {v6},Ljava/lang/Integer;->intValue()I
    move-result v6
    invoke-static {v6,v0},Lio/github/usama6878786/hypervolumefine/SpeakerTrim;->update(II)V
    add-int/lit8 v5,v0,-1
    goto :round
    :regular
    div-int/lit8 v5,v0,2
    :round
    add-int/2addr v4,v5
    div-int/2addr v4,v0
    const/16 v5,30
    invoke-static {v4,v3,v5},Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->clamp(III)I
    move-result v4
    invoke-static {v4},Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4,v2,v3
    invoke-interface {p1,v2},Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    return-object v4
    :passthrough
    const-string v0, "HAL stream="

    .line 403
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v1

    iget-boolean v1, v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->debug:Z

    if-eqz v1, :cond_0

    .line 405
    :try_start_0
    const-string v1, "VolumeFine"

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {p1, v3}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    .line 406
    invoke-interface {p1, v4}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-interface {p1, v5}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " index="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " muted="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " device="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 405
    invoke-virtual {p0, v5, v1, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 410
    :catchall_0
    :cond_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$hookIndexFactors$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 0
    const-string v0, "updateIndexFactors stream="

    .line 385
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v1

    .line 386
    :try_fix
    sget v2,Lio/github/usama6878786/hypervolumefine/CurveGuard;->logical:I
    if-lez v2,:finish_fix
    invoke-interface {p3},Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual {p1,v2},Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v2
    const/4 v0,3
    if-ne v2,v0,:finish_fix
    const/4 v2,0
    const/16 v3,30
    invoke-static {v0,v2,v3},Landroid/media/AudioSystem;->initStreamVolume(III)I
    move-result v2
    const-string v0,"HVFTrim"
    invoke-static {v2},Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-static {v0,v2},Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :finish_fix
    .catchall {:try_fix .. :finish_fix} :fix_failed
    goto :fixed
    :fix_failed
    move-exception v2
    :fixed
    const-string v0, "updateIndexFactors stream="
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v2

    iget-boolean v2, v2, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->debug:Z

    if-eqz v2, :cond_0

    .line 388
    :try_start_0
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p3

    .line 389
    const-string v2, "VolumeFine"

    invoke-virtual {p1, p3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p2, p3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " max="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p0, p2, v2, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v1
.end method

.method synthetic lambda$hookVolumeStepsProperty$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 291
    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v0

    .line 292
    const-string v1, "ro.config.media_vol_steps"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x3

    .line 294
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v1, :cond_0

    .line 293
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v1

    .line 294
    iget-boolean v3, v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-eqz v3, :cond_0

    iget v3, v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    if-lez v3, :cond_0

    iget-object v3, v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 295
    iget p1, v1, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 298
    :cond_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    .line 301
    const-string v1, "ro.vendor.audio.media_vol_stepless"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    .line 302
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    .line 303
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->config()Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;

    move-result-object v0

    .line 304
    iget-boolean v1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->enabled:Z

    if-eqz v1, :cond_1

    iget v1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    if-lez v1, :cond_1

    iget-object v1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->streams:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 305
    iget p1, v0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;->steps:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method synthetic lambda$startReceiverRetry$0$io-github-usama6878786-hypervolumefine-VolumeFineModule()V
    .locals 3

    .line 0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    .line 183
    iget-boolean v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->mReceiverRegistered:Z

    if-nez v1, :cond_0

    const-wide/16 v1, 0x3e8

    .line 185
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 189
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->ensureConfigReceiver()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method

.method public onModuleLoaded(Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;)V
    .locals 2

    .line 95
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "module loaded, process="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    const-string v1, "VolumeFine"

    invoke-virtual {p0, v0, v1, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPackageLoaded(Lio/github/libxposed/api/XposedModuleInterface$PackageLoadedParam;)V
    .locals 3

    .line 100
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageLoadedParam;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 101
    const-string v1, "com.android.systemui"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 104
    const-string v1, "systemui loaded, installing panel hooks"

    const-string v2, "VolumeFine"

    invoke-virtual {p0, v0, v2, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 106
    :try_start_0
    new-instance v0, Lio/github/usama6878786/hypervolumefine/PanelNumber;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageLoadedParam;->getDefaultClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const/4 v0, 0x6

    .line 108
    const-string v1, "systemui hooks failed"

    invoke-virtual {p0, v0, v2, v1, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public onSystemServerStarting(Lio/github/libxposed/api/XposedModuleInterface$SystemServerStartingParam;)V
    .locals 6

    .line 119
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$SystemServerStartingParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 120
    const-string v0, "system_server starting, installing volume hooks"

    const/4 v1, 0x4

    const-string v2, "VolumeFine"

    invoke-virtual {p0, v1, v2, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x6

    .line 123
    :try_start_0
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookAudioServiceCtor(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 125
    const-string v4, "hook AudioService ctor failed"

    invoke-virtual {p0, v0, v2, v4, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 128
    :goto_0
    :try_start_1
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookVolumeStepsProperty(Ljava/lang/ClassLoader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    .line 130
    const-string v4, "hook SystemProperties failed"

    invoke-virtual {p0, v0, v2, v4, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 133
    :goto_1
    :try_start_2
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookVolumeStreamState(Ljava/lang/ClassLoader;)V

    .line 134
    const-string v3, "dali"

    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 135
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookA2dpSafeVolumeTarget(Ljava/lang/ClassLoader;)V

    .line 136
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookA2dpSafeVolumeLimit(Ljava/lang/ClassLoader;)V
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookWarning(Ljava/lang/ClassLoader;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v3

    .line 139
    const-string v4, "hook VolumeStreamState failed"

    invoke-virtual {p0, v0, v2, v4, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_2
    const/4 v0, 0x5

    .line 142
    :try_start_3
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookAbsoluteSet(Ljava/lang/ClassLoader;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v3

    .line 144
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hook setStreamVolume failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 146
    :goto_3
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->ensureConfigReceiver()V

    .line 147
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->startReceiverRetry()V

    .line 149
    :try_start_4
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookIndexFactors(Ljava/lang/ClassLoader;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v3

    .line 151
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hook updateIndexFactors failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 154
    :goto_4
    :try_start_5
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookHalVolume(Ljava/lang/ClassLoader;)V
    invoke-direct {p0,p1},Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hookMiStep(Ljava/lang/ClassLoader;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p1

    .line 156
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "hook AudioSystemAdapter failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v2, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 158
    :goto_5
    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->getApiVersion()I

    move-result p1

    .line 159
    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->getFrameworkName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->getFrameworkVersion()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hooks installed, api="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", framework="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-virtual {p0, v1, v2, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hookWarning(Ljava/lang/ClassLoader;)V
    .locals 5
    :begin
    const-string v0, "com.android.server.audio.SoundDoseHelper"
    const/4 v1, 0
    invoke-static {v0,v1,p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0
    const-string v1, "mEnableCsd"
    invoke-static {v0,v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v4
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    filled-new-array {v1,v1,v1}, [Ljava/lang/Class;
    move-result-object v1
    const-string v2, "checkSafeMediaVolume_l"
    invoke-virtual {v0,v2,v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v1
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    if-ne v1,v2,:done
    const/4 v1,1
    invoke-virtual {v0,v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    invoke-virtual {p0,v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;
    move-result-object v1
    new-instance v2,Lio/github/usama6878786/hypervolumefine/WarningHook;
    invoke-direct {v2,p0}, Lio/github/usama6878786/hypervolumefine/WarningHook;-><init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V
    iput-object v4,v2,Lio/github/usama6878786/hypervolumefine/WarningHook;->csd:Ljava/lang/reflect/Field;
    invoke-interface {v1,v2},Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    const-string v0,"HVFWarning"
    const-string v1,"Media warning switch ready"
    invoke-static {v0,v1},Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :done
    return-void
    .catchall {:begin .. :done} :failed
    :failed
    move-exception v0
    const-string v1,"HVFWarning"
    const-string v2,"Using stock warning"
    invoke-static {v1,v2,v0},Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method final warningEnabled()Z
    .locals 3
    const/4 v1,1
    const-string v0,"volume_fine_high_warning"
    invoke-direct {p0,v0,v1},Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-nez v0,:keep
    const-string v0,"volume_fine_enabled"
    invoke-direct {p0,v0,v1},Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->getInt(Ljava/lang/String;I)I
    move-result v2
    if-ne v2,v1,:keep
    const/4 v1,0
    :keep
    return v1
.end method
