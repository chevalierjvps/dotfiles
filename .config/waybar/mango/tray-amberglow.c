/*
 * Universal Amberglow CRT Phosphor icon tinting shim for Waybar System Tray.
 * Maps all tray icons (StatusNotifierItem pixmaps & symbolic icons) onto the
 * Amberglow phosphor ramp (#2b2014 -> #e8952d -> #f6d8a0) while preserving
 * full alpha anti-aliasing and internal icon contrast.
 *
 * Build:
 *   gcc -shared -fPIC -O2 ~/.config/waybar/mango/tray-amberglow.c \
 *       -o ~/.local/lib/waybar-tray-amberglow.so \
 *       $(pkg-config --cflags gtk+-3.0 gdk-pixbuf-2.0) -ldl
 */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <gdk/gdk.h>
#include <gdk-pixbuf/gdk-pixbuf.h>
#include <gtk/gtk.h>
#include <stdint.h>

static inline uint8_t clamp_u8(double v) {
    if (v < 0.0) return 0;
    if (v > 255.0) return 255;
    return (uint8_t)(v + 0.5);
}

static GdkPixbuf *tint_pixbuf_amberglow(const GdkPixbuf *src) {
    if (!src) return NULL;
    int w = gdk_pixbuf_get_width(src);
    int h = gdk_pixbuf_get_height(src);
    int n_channels = gdk_pixbuf_get_n_channels(src);
    int bps = gdk_pixbuf_get_bits_per_sample(src);

    /* Only tint small bar/tray icons; leave any larger images untouched */
    if (w <= 0 || h <= 0 || w > 128 || h > 128 || bps != 8 || n_channels < 3) {
        return NULL;
    }

    GdkPixbuf *copy = gdk_pixbuf_copy(src);
    if (!copy) return NULL;

    int rowstride = gdk_pixbuf_get_rowstride(copy);
    guchar *pixels = gdk_pixbuf_get_pixels(copy);

    /* Two-stop phosphor ramp:
     *   L = 0.00 -> #2c2115 (44, 33, 21)   dark bronze details
     *   L = 0.55 -> #e8952d (232, 149, 45) core Amberglow amber
     *   L = 1.00 -> #f5d79b (245, 215, 155) warm phosphor cream highlight
     */
    for (int y = 0; y < h; y++) {
        guchar *row = pixels + y * rowstride;
        for (int x = 0; x < w; x++) {
            guchar *p = row + x * n_channels;
            if (n_channels >= 4 && p[3] == 0) {
                continue;
            }
            double r = p[0] / 255.0;
            double g = p[1] / 255.0;
            double b = p[2] / 255.0;

            /* Perceptual luminance with gentle lift so dark glyphs stay crisp */
            double lum = 0.299 * r + 0.587 * g + 0.114 * b;
            /* Boost flat dark icons slightly while keeping contrast */
            double t = lum;
            double out_r, out_g, out_b;

            if (t <= 0.55) {
                double k = t / 0.55;
                out_r = 44.0  + (232.0 - 44.0)  * k;
                out_g = 33.0  + (149.0 - 33.0)  * k;
                out_b = 21.0  + (45.0  - 21.0)  * k;
            } else {
                double k = (t - 0.55) / 0.45;
                out_r = 232.0 + (245.0 - 232.0) * k;
                out_g = 149.0 + (215.0 - 149.0) * k;
                out_b = 45.0  + (155.0 - 45.0)  * k;
            }

            p[0] = clamp_u8(out_r);
            p[1] = clamp_u8(out_g);
            p[2] = clamp_u8(out_b);
        }
    }

    return copy;
}

cairo_surface_t *gdk_cairo_surface_create_from_pixbuf(
    const GdkPixbuf *pixbuf,
    int scale,
    GdkWindow *for_window
) {
    typedef cairo_surface_t *(*orig_fn_t)(const GdkPixbuf *, int, GdkWindow *);
    static orig_fn_t orig_fn = NULL;
    if (!orig_fn) {
        orig_fn = (orig_fn_t)dlsym(RTLD_NEXT, "gdk_cairo_surface_create_from_pixbuf");
    }
    if (!orig_fn) return NULL;

    GdkPixbuf *tinted = tint_pixbuf_amberglow(pixbuf);
    cairo_surface_t *surf = orig_fn(tinted ? tinted : pixbuf, scale, for_window);
    if (tinted) g_object_unref(tinted);
    return surf;
}

void gtk_image_set_from_pixbuf(GtkImage *image, GdkPixbuf *pixbuf) {
    typedef void (*orig_fn_t)(GtkImage *, GdkPixbuf *);
    static orig_fn_t orig_fn = NULL;
    if (!orig_fn) {
        orig_fn = (orig_fn_t)dlsym(RTLD_NEXT, "gtk_image_set_from_pixbuf");
    }
    if (!orig_fn) return;

    GdkPixbuf *tinted = tint_pixbuf_amberglow(pixbuf);
    orig_fn(image, tinted ? tinted : pixbuf);
    if (tinted) g_object_unref(tinted);
}
