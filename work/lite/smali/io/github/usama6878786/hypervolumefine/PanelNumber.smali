.class final Lio/github/usama6878786/hypervolumefine/PanelNumber;
.super Ljava/lang/Object;
.source "PanelNumber.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;
    }
.end annotation


# static fields
.field private static final DRAG_FEEDBACK_INTERVAL_MS:J = 0x32L

.field private static final TAG:Ljava/lang/String; = "VolumeFine"

.field private static final VOLUME_COLUMN:Ljava/lang/String; = "com.android.systemui.miui.volume.VolumeColumn"

.field private static final VOLUME_WINDOW_TYPES:[I

.field private static sInstalled:Z


# instance fields
.field private audio:Landroid/media/AudioManager;

.field private decor:Landroid/view/View;

.field private dragBounds:Landroid/graphics/Rect;

.field private dragVolume:I

.field private dragging:Z

.field private final handler:Landroid/os/Handler;

.field private lastTickAt:J

.field private final m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

.field private final number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

.field private slider:Landroid/view/View;

.field private final sliderTransform:Landroid/graphics/Matrix;

.field private final touchHooks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final updateNumber:Ljava/lang/Runnable;

.field private final updateSlider:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final visibleSlider:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$fgetdecor(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lio/github/usama6878786/hypervolumefine/PanelNumber;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mclearPanel(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V
    .locals 0

    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->clearPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshDragHaptic(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V
    .locals 0

    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->refreshDragHaptic()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshNumber(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V
    .locals 0

    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->refreshNumber()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x7de

    const/16 v1, 0x7e4

    .line 32
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->VOLUME_WINDOW_TYPES:[I

    return-void
.end method

.method constructor <init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->handler:Landroid/os/Handler;

    .line 38
    new-instance v0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    invoke-direct {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;-><init>()V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    .line 41
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sliderTransform:Landroid/graphics/Matrix;

    .line 42
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->visibleSlider:Landroid/graphics/Rect;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->touchHooks:Ljava/util/Set;

    .line 46
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragBounds:Landroid/graphics/Rect;

    .line 50
    new-instance v0, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda1;-><init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateSlider:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 55
    new-instance v0, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$1;-><init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateNumber:Ljava/lang/Runnable;

    .line 67
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    return-void
.end method

.method private bindSlider(Landroid/view/View;)V
    .locals 1

    .line 209
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eq v0, p1, :cond_0

    const/4 v0, 0x0

    .line 210
    iput-boolean v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragging:Z

    .line 211
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 213
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->refreshNumber()V

    :cond_0
    return-void
.end method

.method private clearPanel()V
    .locals 2

    .line 197
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateNumber:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 198
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateSlider:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 201
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 202
    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    invoke-virtual {v0, v1}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/4 v0, 0x0

    .line 204
    invoke-direct {p0, v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->bindSlider(Landroid/view/View;)V

    .line 205
    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    return-void
.end method

.method private static findMediaSlider(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 251
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 254
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 255
    const-string v2, "MiuiVolumeSeekBar"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "VolumeSeekBar"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 256
    :cond_1
    invoke-static {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->isMediaSlider(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 259
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 260
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 261
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 262
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->findMediaSlider(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-object v1
.end method

.method private findSlider(Landroid/view/View;)Landroid/view/View;
    .locals 2

    if-eqz p1, :cond_2

    .line 240
    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    .line 244
    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-static {v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->isMediaSlider(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 245
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    return-object p1

    .line 247
    :cond_1
    invoke-static {p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->findMediaSlider(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private hookPanelTouch(Landroid/view/View;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 121
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Landroid/view/MotionEvent;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "dispatchTouchEvent"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 122
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->touchHooks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 125
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-virtual {v0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    new-instance v1, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda0;-><init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    invoke-interface {v0, v1}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 153
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->touchHooks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static isMediaSlider(Landroid/view/View;)Z
    .locals 3

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 275
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 276
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.android.systemui.miui.volume.VolumeColumn"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 277
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p0

    const/4 v1, 0x3

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    .line 274
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static isVolumePanel(Landroid/view/WindowManager$LayoutParams;)Z
    .locals 7

    .line 158
    sget-object v0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->VOLUME_WINDOW_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget v5, v0, v3

    .line 159
    iget v6, p0, Landroid/view/WindowManager$LayoutParams;->type:I

    if-ne v6, v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 163
    :cond_1
    invoke-virtual {p0}, Landroid/view/WindowManager$LayoutParams;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 164
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "VolumePanel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v4

    :cond_2
    return v2
.end method

.method private onVolumePanelAdded(Landroid/view/View;)V
    .locals 4

    .line 168
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-ne v0, p1, :cond_0

    return-void

    .line 171
    :cond_0
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->clearPanel()V

    .line 172
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    .line 174
    :try_start_0
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->hookPanelTouch(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 176
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[sysui] touch hook failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    const-string v3, "VolumeFine"

    invoke-virtual {v1, v2, v3, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 178
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    .line 179
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateSlider:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 180
    new-instance v0, Lio/github/usama6878786/hypervolumefine/PanelNumber$2;

    invoke-direct {v0, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$2;-><init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 190
    invoke-virtual {p1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    invoke-virtual {v0, v1}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 191
    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->findSlider(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->bindSlider(Landroid/view/View;)V

    .line 192
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->syncSliderGeometry()V

    .line 193
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->updateNumber:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private performDragFeedback()V
    .locals 3

    .line 300
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 301
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isHapticFeedbackEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 302
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "haptic_feedback_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 306
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshDragHaptic()V
    .locals 6

    .line 284
    iget-boolean v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragging:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    .line 287
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    .line 288
    iget v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragVolume:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 291
    :cond_1
    iput v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragVolume:I

    .line 292
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 293
    iget-wide v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->lastTickAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x32

    cmp-long v2, v2, v4

    if-ltz v2, :cond_2

    .line 294
    iput-wide v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->lastTickAt:J

    .line 295
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->performDragFeedback()V

    :cond_2
    :goto_0
    return-void
.end method

.method private refreshNumber()V
    .locals 5

    .line 310
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    if-nez v1, :cond_0

    goto :goto_2

    .line 313
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 314
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "volume_fine_enabled"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1

    .line 316
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "volume_fine_show_number"

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 318
    :goto_0
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    const/4 v2, 0x3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    invoke-virtual {v3, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    :goto_1
    iget-object v4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    .line 319
    invoke-virtual {v4, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    .line 320
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 321
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 318
    invoke-virtual {v1, v3, v2, v4, v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->update(IIFF)V

    :cond_3
    :goto_2
    return-void
.end method

.method private syncSliderGeometry()V
    .locals 6

    .line 219
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->visibleSlider:Landroid/graphics/Rect;

    .line 220
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 225
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-eq v0, v3, :cond_2

    .line 226
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v3

    mul-float/2addr v2, v3

    .line 227
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-nez v3, :cond_1

    .line 228
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    invoke-virtual {v0, v1}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->setAlpha(I)V

    return-void

    .line 231
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    .line 233
    :cond_2
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sliderTransform:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 234
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sliderTransform:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3}, Landroid/view/View;->transformMatrixToGlobal(Landroid/graphics/Matrix;)V

    .line 235
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sliderTransform:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3}, Landroid/view/View;->transformMatrixToLocal(Landroid/graphics/Matrix;)V

    .line 236
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    iget-object v4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v0, v1, v1, v3, v4}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->setBounds(IIII)V

    .line 237
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sliderTransform:Landroid/graphics/Matrix;

    iget-object v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    iget-object v4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->setGeometry(Landroid/graphics/Matrix;III)V

    return-void

    .line 221
    :cond_3
    :goto_1
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->number:Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;

    invoke-virtual {v0, v1}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->setAlpha(I)V

    return-void
.end method


# virtual methods
.method install(Ljava/lang/ClassLoader;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 71
    sget-boolean v0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sInstalled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 74
    sput-boolean v0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->sInstalled:Z

    .line 76
    const-string v1, "android.view.WindowManagerImpl"

    const-string v2, "android.view.WindowManagerGlobal"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const-string v5, "VolumeFine"

    const/4 v6, 0x2

    if-ge v3, v6, :cond_5

    aget-object v7, v1, v3

    .line 78
    :try_start_0
    invoke-static {v7, v2, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    .line 79
    invoke-virtual {v8}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v8

    array-length v9, v8

    move v10, v2

    :goto_1
    if-ge v10, v9, :cond_4

    aget-object v11, v8, v10

    .line 80
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "addView"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    goto :goto_2

    .line 83
    :cond_1
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    .line 84
    array-length v13, v12

    if-lt v13, v6, :cond_3

    aget-object v12, v12, v2

    const-class v13, Landroid/view/View;

    if-eq v12, v13, :cond_2

    goto :goto_2

    .line 87
    :cond_2
    invoke-virtual {v11, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 88
    iget-object v12, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-virtual {v12, v11}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v11

    const/high16 v12, -0x80000000

    invoke-interface {v11, v12}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setPriority(I)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v11

    new-instance v12, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda2;

    invoke-direct {v12, p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$$ExternalSyntheticLambda2;-><init>(Lio/github/usama6878786/hypervolumefine/PanelNumber;)V

    invoke-interface {v11, v12}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    :cond_3
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :catchall_0
    move-exception v6

    .line 113
    iget-object v8, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "[sysui] hook "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " failed: "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-virtual {v8, v7, v5, v6}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 117
    :cond_5
    iget-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[sysui] installed, addView hooks="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p1, v1, v5, v0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$hookPanelTouch$0$io-github-usama6878786-hypervolumefine-PanelNumber(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    if-eqz v0, :cond_8

    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 129
    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/MotionEvent;

    .line 130
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-nez v2, :cond_2

    .line 132
    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    iget-object v6, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragBounds:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragBounds:Landroid/graphics/Rect;

    .line 133
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    float-to-int v6, v6

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Rect;->contains(II)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x1002

    .line 134
    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    .line 135
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v5, "volume_fine_drag_haptic"

    invoke-static {v1, v5, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->slider:Landroid/view/View;

    .line 137
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v5, "volume_fine_enabled"

    invoke-static {v1, v5, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragging:Z

    if-eqz v1, :cond_2

    .line 140
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->audio:Landroid/media/AudioManager;

    invoke-virtual {v1, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    iput v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragVolume:I

    .line 143
    :cond_2
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    if-eq v2, v1, :cond_3

    if-ne v2, v4, :cond_4

    .line 145
    :cond_3
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->refreshDragHaptic()V

    :cond_4
    if-nez v2, :cond_5

    .line 147
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_5
    if-eq v2, v4, :cond_7

    if-ne v2, v3, :cond_6

    goto :goto_1

    :cond_6
    return-object p1

    .line 149
    :cond_7
    :goto_1
    iput-boolean v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->dragging:Z

    return-object p1

    .line 127
    :cond_8
    :goto_2
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$install$0$io-github-usama6878786-hypervolumefine-PanelNumber(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 89
    const-string v0, "VolumeFine"

    .line 0
    const-string v1, "[sysui] addView type="

    .line 89
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    .line 91
    :try_start_0
    invoke-interface {p1, v3}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v3

    .line 92
    instance-of v4, v3, Landroid/view/WindowManager$LayoutParams;

    if-eqz v4, :cond_1

    .line 93
    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 94
    iget-object v4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-virtual {v4}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->debugEnabled()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 95
    iget-object v4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    iget v5, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 96
    invoke-virtual {v3}, Landroid/view/WindowManager$LayoutParams;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " title="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    .line 95
    invoke-virtual {v4, v5, v0, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_0
    invoke-static {v3}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->isVolumePanel(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 99
    invoke-interface {p1, v1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object p1

    .line 100
    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 101
    check-cast p1, Landroid/view/View;

    invoke-direct {p0, p1}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->onVolumePanelAdded(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p1

    .line 106
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->m:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[sysui] panel detect failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x5

    invoke-virtual {v1, v3, v0, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method synthetic lambda$new$0$io-github-usama6878786-hypervolumefine-PanelNumber()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber;->decor:Landroid/view/View;

    invoke-direct {p0, v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->findSlider(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->bindSlider(Landroid/view/View;)V

    .line 52
    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber;->syncSliderGeometry()V

    const/4 v0, 0x1

    return v0
.end method
