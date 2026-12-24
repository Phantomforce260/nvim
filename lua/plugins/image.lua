local git = require("functions.git")

return git.plugin("Image", {
    dependencies = { git.plugin("Plenary") },
    opts = {
        backend = "kitty",
        processor = "magick_cli",

        integrations = {
            markdown = {
                enabled = true,
                download_remote_images = true,
                only_render_image_at_cursor = false,
                filetypes = { "markdown", "vimwiki" }
            }
        },

        max_width_window_percentage = 100,
        max_height_window_percentage = 100,
        window_overlap_clear_enabled = true,
        window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" }
    }
})
