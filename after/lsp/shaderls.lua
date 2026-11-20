return {
    cmd = { "shader-ls", "stdio" },
    filetypes = { "glsl", "shaderlab" },
    root_dir = function(buf, on_dir)
        on_dir(vim.fs.root(buf, function(name, _)
            return vim.fs.ext(name) == "csproj"
        end))
    end,
    settings = {
        ShaderLab = {
            CompletionWord = true,
        },
    },
}
