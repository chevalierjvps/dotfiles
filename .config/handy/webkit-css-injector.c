/*
 * Lightweight WebKitGTK UserStyleSheet injector for Handy (Amberglow CRT Theme).
 * Intercepts webkit_user_content_manager_new() and injects ~/.config/handy/amberglow.css
 * into every WebView (both main window and RecordingOverlay).
 *
 * Build:
 *   gcc -shared -fPIC -O2 ~/.config/handy/webkit-css-injector.c \
 *       -o ~/.local/lib/handy-amberglow.so $(pkg-config --cflags webkit2gtk-4.1) -ldl
 */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <webkit2/webkit2.h>

static char *read_css_file(void) {
    char path[1024];
    const char *env_path = getenv("HANDY_CUSTOM_CSS");
    if (env_path && env_path[0] != '\0') {
        snprintf(path, sizeof(path), "%s", env_path);
    } else {
        const char *home = getenv("HOME");
        if (!home) return NULL;
        snprintf(path, sizeof(path), "%s/.config/handy/amberglow.css", home);
    }

    FILE *f = fopen(path, "rb");
    if (!f) return NULL;
    if (fseek(f, 0, SEEK_END) != 0) {
        fclose(f);
        return NULL;
    }
    long len = ftell(f);
    if (len <= 0 || len > 512 * 1024) {
        fclose(f);
        return NULL;
    }
    rewind(f);

    char *buf = malloc((size_t)len + 1);
    if (!buf) {
        fclose(f);
        return NULL;
    }
    size_t n = fread(buf, 1, (size_t)len, f);
    buf[n] = '\0';
    fclose(f);
    return buf;
}

WebKitUserContentManager *webkit_user_content_manager_new(void) {
    typedef WebKitUserContentManager *(*orig_fn_t)(void);
    static orig_fn_t orig_fn = NULL;
    if (!orig_fn) {
        orig_fn = (orig_fn_t)dlsym(RTLD_NEXT, "webkit_user_content_manager_new");
    }
    if (!orig_fn) return NULL;

    WebKitUserContentManager *mgr = orig_fn();
    if (mgr) {
        char *css = read_css_file();
        if (css) {
            WebKitUserStyleSheet *sheet = webkit_user_style_sheet_new(
                css,
                WEBKIT_USER_CONTENT_INJECT_ALL_FRAMES,
                WEBKIT_USER_STYLE_LEVEL_USER,
                NULL,
                NULL
            );
            if (sheet) {
                webkit_user_content_manager_add_style_sheet(mgr, sheet);
                webkit_user_style_sheet_unref(sheet);
            }
            free(css);
        }
    }
    return mgr;
}
